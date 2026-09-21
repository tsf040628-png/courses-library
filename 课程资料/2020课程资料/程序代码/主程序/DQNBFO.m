%% 多目标Q学习细菌觅食算法

function [HV,nrep]=DQNBFO()
% tic
clear global;
clear; clc;
% mex mexPPPA.cpp
%% 得到风电数据
global POSITIONS;
global positions;
global Wind_P;
global Wind_Q;
global Possibility;
[Wind_P,Wind_Q,Possibility]=PEM_WindSpeed;
POSITIONS=[13,21,24,31]';
positions=POSITIONS;

%% 问题初始化
CostFunction=@(x) PEM_ObjFunValue(x,Wind_P,Wind_Q,positions,Possibility);%成本函数
% CostFunction=@(x) shell(x);      % Cost Function
nVar=5;             % Number of Decision Variables，In DNR,it's number of open branches
A = [18 19 20 33 7 6 5 4 3 2 0 0 0 0 0 0
     9 10 11 12 13 14 34 0 0 0 0 0 0 0 0 0
     33 21 35 11 10 9 8 0 0 0 0 0 0 0 0 0
     6 7 8 34 15 16 17 36 32 31 30 29 28 27 26 25
     3 4 5 6 25 27 28 37 24 23 22 0 0 0 0 0]';             %这里有个转置符号
p=size(A,2);        %自变量的维数
global bound;
bound=sum(A~=0,1);
s=50;               %细菌的数量
Nc=1;               %趋化步骤次数Q矩阵生成后，设置为1即可
Nre=10;              %复制步骤的次数        这两个步骤越多越好
Ned=10;              %迁徙事件的次数        这两个步骤越多越好
Sr=s/2;             %每次迁徙中细菌消亡的数目
Ped=0.25;           %迁徙概率
% c=2;                %每个细菌的步长
nGrid=5;            % Number of Grids per Dimension
alpha=0.1;          % Inflation Rate
NumHV=0;
% r=[1,1,1];
r=[1,1,1,1,14];
gamma=2;            % Deletion Selection Pressure
nRep=5000;           %外部存储器的容量
rr=0.5;              %交叉率
global itsum;
global itnow;
itsum=Nre*Ned;
itnow=0;

empty_particle.state=[];
empty_particle.Index=[];
empty_particle.Cost=[];
% empty_particle.action=[];
empty_particle.IsDominated=[];          %占主导地位的
empty_particle.GridIndex=[];
empty_particle.GridSubIndex=[];
bacterial=repmat(empty_particle,s,1);

% BuildDQN();
global DQN;                 %这条指令常有
load('DQN5mubiao.mat')
% save('DQN5mubiao.mat','DQN')
% load('DQN2.mat')
% load('DQN3_gama0.8.mat')
% load('DQN4_gama0.1.mat')
% save('DQN4_gama0.1.mat','DQN')

for i=1:s
    bacterial(i).state=[10,2,1,6,11];
%     bacterial(i).state=[4,7,3,8,8];
    bacterial(i).Index=transP(bacterial(i).state);
    bacterial(i).Cost=CostFunction(bacterial(i).Index);
end

bacterial=DetermineDomination(bacterial);       %确定统治
rep=bacterial(~[bacterial.IsDominated]);
Grid=CreateGrid(rep,nGrid,alpha);               %建立网格

for i=1:numel(rep)                           %该处可以加parfor
    rep(i)=FindGridIndex(rep(i),Grid);
end
rep=DetermineDomination(rep);
rep=rep(~[rep.IsDominated]);
rep=delerep(rep);
% SP=spacing3d(rep); 

%% Main Loop
% 迁徙循环
% hhh=waitbar(0,'主程序运行中...');  %进度条
for ell=1:Ned 
    
    % 复制循环
    for K=1:Nre
        itnow=itnow+1;
%         hhh=waitbar(itnow/itsum);
        
        % 趋向性循环
        for j=1:Nc

            % 计算所有细菌的Cost
            for i=1:s
                bacterial(i)=upstate(bacterial(i),rep,Wind_P,Wind_Q,positions,Possibility);
%                 bacterial(i).Index=transP(bacterial(i).state);
%                 bacterial(i).Cost=CostFunction(bacterial(i).Index);
            end

        end
        
         % 更新存储器
        bacterial=DetermineDomination(bacterial);  %在Reword函数中计算的为bact与rep的支配关系，这里需要再计算bact之间的支配关系
        rep=[rep ; bacterial(~[bacterial.IsDominated])];
        rep=DetermineDomination(rep);
        rep=rep(~[rep.IsDominated]);
        rep=delerep(rep);
        
        if numel(rep)>nRep                      %如果外部存储器满了
            Grid=CreateGrid(rep,nGrid,alpha);
            for i=1:numel(rep)                          %numei为返回数组元素的数目,该处可以加parfor
                rep(i)=FindGridIndex(rep(i),Grid);
            end
            
            Extra=numel(rep)-nRep;
            for e=1:Extra
                rep=DeleteOneRepMemebr(rep,gamma);
            end
        end
        NumHV=NumHV+1;
        hv_rep_cost=[rep.Cost]';
        HV(NumHV)=mexPPPA( hv_rep_cost,r,10000, 6);
%         SP(NumHV)=spacing3d(rep);          %计算spacing指标
        
         %复制部分代码
%         % 删除
        Grid=CreateGrid(bacterial,nGrid,alpha);
        parfor i=1:numel(bacterial)                          %numei为返回数组元素的数目,该处可以加parfor
            bacterial(i)=FindGridIndex(bacterial(i),Grid);
        end
        
        if numel(bacterial(~[bacterial.IsDominated]))<=Sr       %如果非支配数目的小于所需的，则从被支配中删除需要删除的个数即可
            bacterial2=bacterial([bacterial.IsDominated]);      %被支配的个体组成一个种群
            bacterial=bacterial(~[bacterial.IsDominated]);      %非支配个体组成一个种群
            for e=1:(s-Sr)
                bacterial2=DeleteOneRepMemebr(bacterial2,gamma);
            end
            bacterial=[bacterial;bacterial2];
        else                                                    %如果非支配的个数大于所需的，则除了要删除配置配的，还应该删除非支配的个数大于需索的那部分
            bacterial=bacterial(~[bacterial.IsDominated]);         
            Extra=numel(bacterial)-Sr;
            for e=1:Extra
                bacterial=DeleteOneRepMemebr(bacterial,gamma);
            end
        end
        
        % 剩下的进行复制  这里被删除的个数必须小于s/2，即剩下的个数必须大于s/2,这里采用交叉复制
        for i=1:(s-Sr)
            Numr=numel(rep);
            I=round(unifrnd(ones(1,2),Numr*ones(1,2),1,2));
            Pos=[];
            for i2=1:p
                if rand>rr
                    Pos=[Pos,rep(I(1)).state(i2)];
                else
                    Pos=[Pos,rep(I(2)).state(i2)];
                end
            end
            bacterial(Sr+i).state=Pos;
        end
    end
    % 迁徙部分程序
    for i=1:s
        if Ped>rand()           
            bacterial(i).state= round(unifrnd(ones(1,p),bound,1,p));
        end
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
% % xxmax=max(ans(1,:));
% % xxmin=min(ans(1,:));
% % yymax=max(ans(2,:));
% % yymin=min(ans(2,:));
% % zzmax=max(ans(3,:));
% % zzmin=min(ans(3,:));
%  disp('弃风量 电压偏差 支路最大视在功率');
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
% save Q2 Q;
% save AP2 AP;

% close(hhh);
% toc

end
% save DQNrep rep;
% save DQNrep16 rep;
