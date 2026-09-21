%% 多目标Q学习细菌觅食算法

function [HV,SP,MD,nrep,rep]=MOPSO2()
% tic
clear global;
clear; clc;
% mex mexPPPA.cpp
%% 得到风电数据
global POSITIONS;
[Wind_P,Wind_Q,Possibility]=PEM_WindSpeed;
POSITIONS=[13,21,24,31]';
positions=POSITIONS;

%% 问题初始化
% CostFunction=@(x) shell(x);      % Cost Function
CostFunction=@(x) PEM_ObjFunValue(x,Wind_P,Wind_Q,positions,Possibility);%成本函数
nVar=5;             % Number of Decision Variables，In DNR,it's number of open branches
VarSize=[1 nVar];
VarMin = 0.5; 
A = [18 19 20 33 7 6 5 4 3 2 0 0 0 0 0 0
     9 10 11 12 13 14 34 0 0 0 0 0 0 0 0 0
     33 21 35 11 10 9 8 0 0 0 0 0 0 0 0 0
     6 7 8 34 15 16 17 36 32 31 30 29 28 27 26 25
     3 4 5 6 25 27 28 37 24 23 22 0 0 0 0 0]';             %这里有个转置符号
pp=size(A,2);        %自变量的维数
maxP=sum(A~=0,1);
global bound;
bound=sum(A~=0,1);
count=0;

% tic;
MaxIt=200;           % Maximum Number of Iterations   这里我为了节省时间改成了10，但是得到的结果和原来的50差别不大
nPop=100;            % Population Size
nRep=3000;            % Repository Size
% w=0.5;              % Inertia Weight
wmax=0.9;
wmin=0.4;

c1=2.05;               % Personal Learning Coefficient
c2=2.05;               % Global Learning Coefficient
nGrid=5;            % Number of Grids per Dimension
alpha=0.1;          % Inflation Rate                        膨胀率
beta=2;             % Leader Selection Pressure
gamma=2;            % Deletion Selection Pressure
mu=0.15*1;             % Mutation Rate                        突变率
sig = zeros(nPop,nVar);    %the values of sigmoid function      函数值
index = zeros(nPop,nVar);  %index of position of each swarm     粒子索引
convergence=zeros(5,1);
precision=0.001;
r=[1,1,1,1,14];
% r=[0.7,0.3,1,0.7,13.5];
NumHV=0;
%% 种群初始化
empty_particle.Position=[];
empty_particle.Index=[];
empty_particle.Velocity=[];
empty_particle.Cost=[];
empty_particle.Best.Position=[];
empty_particle.Best.Cost=[];
empty_particle.IsDominated=[];          %占主导地位的
empty_particle.GridIndex=[];
empty_particle.GridSubIndex=[];
empty_particle.noi=[];  
pop=repmat(empty_particle,nPop,1);
p = zeros(nPop,nVar);
p_mu = zeros(nPop,nVar);

for i=1:nPop  %该处加parfor将运行错误

    pop(i).Index= round(unifrnd(ones(1,pp),maxP,1,pp));
    pop(i).Position=transP(pop(i).Index);
    pop(i).Velocity=zeros(VarSize);
    pop(i).Cost=CostFunction(pop(i).Position);
    % Update Personal Best
    pop(i).Best.Index=pop(i).Index;
    pop(i).Best.Cost=pop(i).Cost;
    pop(i).noi=0;
end

% Determine Domination
pop=DetermineDomination(pop);       %确定统治
rep=pop(~[pop.IsDominated]);        %把pop中没有被统治的粒子复制到库（rep）中
rep=delerep3(rep);
Grid=CreateGrid(rep,nGrid,alpha);   %建立网格
parfor i=1:numel(rep)                  %该处可以加parfor
    rep(i)=FindGridIndex(rep(i),Grid);
end

%% MOPSO
for it=1:MaxIt
   w=wmax-(wmax-wmin)*it/MaxIt;
    for i=1:nPop
        pop(i).noi=it;
        leader=SelectLeader(rep,beta);                              %从精英中随机挑选一个统治个体
                   
        pop(i).Velocity = w*pop(i).Velocity ...                     %生成速度v
            +c1*rand(VarSize).*(pop(i).Best.Index-pop(i).Index) ...
            +c2*rand(VarSize).*(leader.Index-pop(i).Index);

        pop(i).Index=round(pop(i).Index+pop(i).Velocity);
        for j=1:nVar                %检验是否越界
            if pop(i).Index(j)<1
                pop(i).Index(j)=1;
            end
            if pop(i).Index(j)>bound(j)
                pop(i).Index(j)=bound(j);
            end
        end
        pop(i).Position=transP(pop(i).Index);
        pop(i).Cost = CostFunction(pop(i).Position);    %计算新粒子的两个目标函数
        count=count+1;
        % Apply Mutation                                把突变应用进去
        pm=(1-(it-1)/(MaxIt-1))^(1/mu);
        if rand<pm
            [p_mu,xnew] = Mutate_DNR(pop(i).Index,pm,VarMin,A);
            NewSol.Position=p_mu;
            NewSol.Cost=CostFunction(NewSol.Position);
            count=count+1;
            if Dominates(NewSol,pop(i))             %如果变异之后函数值优于原函数，则新粒子替换原粒子
                pop(i).Position=NewSol.Position;
                pop(i).Cost=NewSol.Cost;
                pop(i).Index=xnew;

            elseif Dominates(pop(i),NewSol)         %什么都不做
                % Do Nothing

            else
                if rand<0.5                         %如果rand<0.5则仍然替换原粒子
                    pop(i).Position=NewSol.Position;
                    pop(i).Cost=NewSol.Cost;
                    pop(i).Index=xnew;
                end
            end
        end
        
        if Dominates(pop(i),pop(i).Best)            %如果此时粒子的函数值优于最优值，则替换最优值
            pop(i).Best.Index=pop(i).Index;
            pop(i).Best.Cost=pop(i).Cost;
            
        elseif Dominates(pop(i).Best,pop(i))
            % Do Nothing
            
        else
            if rand<0.5                                 %如果rand<0.5则替换最优值
                pop(i).Best.Index=pop(i).Index;
                pop(i).Best.Cost=pop(i).Cost;
            end
        end
        
    end                                                %第一个粒子被计算完成

    pop=DetermineDomination(pop);                   %添加被统治位
    % Add Non-Dominated Particles to REPOSITORY 
    rep=[rep ; pop(~[pop.IsDominated])]; %#ok       %添加未被统治的粒子入库（库就是rep，即将pop中未被统治的粒子加入rep中）
    
    % Determine Domination of New Resository Members
    rep=DetermineDomination(rep);                   %为新的库确立被统治位
    
    % Keep only Non-Dminated Memebrs in the Repository
    rep=rep(~[rep.IsDominated]);                    %将原来的库中的未被统治的粒子，留在库中，其他的清除
    rep=delerep3(rep);
    % Update Grid
    Grid=CreateGrid(rep,nGrid,alpha);           %更新网格，重新划分网格，重新确定优劣等级

    % Update Grid Indices
    parfor i=1:numel(rep)                          %numei为返回数组元素的数目,该处可以加parfor
        rep(i)=FindGridIndex(rep(i),Grid);
    end
        
    % Check if Repository is Full               如果满了，随机删除多余的粒子
    if numel(rep)>nRep
        
        Extra=numel(rep)-nRep;
        parfor e=1:Extra
            rep=DeleteOneRepMemebr(rep,gamma);
        end
        
    end
    
    NumHV=NumHV+1;
    hv_rep_cost=[rep.Cost]';
    HV(NumHV)=mexPPPA( hv_rep_cost,r,10000, 6);
    SP(NumHV)=spacing5d(rep);          %计算spacing指标
    MD(NumHV)=mean((sum(abs([rep.Cost]-r').^2,1)).^0.5);
    if ~mod(it,10)
        clc;
        fprintf('%d generations completed\n',it);
    end
end

%% Resluts   画图
% rep_costs=[rep.Cost];
% xxmax=max(rep_costs(1,:));
% xxmin=min(rep_costs(1,:));
% yymax=max(rep_costs(2,:));
% yymin=min(rep_costs(2,:));
% zzmax=max(rep_costs(3,:));
% zzmin=min(rep_costs(3,:));
% disp('弃风量 电压偏差 支路最大视在功率');
% temp=[xxmin yymin zzmin;xxmax yymax zzmax]
% % disp(temp);
% temp1=(temp(2,:)-temp(1,:))/6;
% temp2=[temp(1,:)-temp1;temp(2,:)+temp1];
% figure(1);
% subplot(2,2,1);
% scatter3(rep_costs(1,:),rep_costs(2,:),rep_costs(3,:),'r*');    %该处做了改动，交换了x，y的位置 1-弃风量 1-电压偏差 3-视在功率
% axis([temp2(1,1),temp2(2,1),temp2(1,2),temp2(2,2),temp2(1,3),temp2(2,3)]);
% xlabel('弃风量(MW)）');
% ylabel('电压偏差（p.u.）');
% zlabel('支路最大视在功率（MVA）');
% subplot(2,2,2);
% scatter(rep_costs(1,:),rep_costs(2,:),'r*');  
% axis([temp2(1,1),temp2(2,1),temp2(1,2),temp2(2,2)]);
% xlabel('弃风量(MW)）');
% ylabel('电压偏差（p.u.）');
% subplot(2,2,3);
% scatter(rep_costs(2,:),rep_costs(3,:),'r*');
% axis([temp2(1,2),temp2(2,2),temp2(1,3),temp2(2,3)]);
% xlabel('电压偏差（p.u.）');
% ylabel('支路最大视在功率（MVA）');
% subplot(2,2,4);
% scatter(rep_costs(1,:),rep_costs(3,:),'r*'); 
% axis([temp2(1,1),temp2(2,1),temp2(1,3),temp2(2,3)]);
% xlabel('弃风量(MW)）');
% ylabel('支路最大视在功率（MVA）');
% 
% figure(2);
% hold on
% subplot(1,1,1);
% plot(1:NumHV,HV);
% xlabel('iteraton');
% ylabel('HV');
% 
% figure(3);
% subplot(1,1,1);
% plot(1:NumHV,SP);
% xlabel('iteraton');
% ylabel('SP');

nrep=numel(rep);
% save psorep821 rep
% save psoHV821 HV
% save psoSP821 SP
% toc

end

% save psorep821 rep
% save psoHV821 HV
% save psoSP821 SP


