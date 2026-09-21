%% 细菌觅食算法

function [HV,nrep]=BFOA_DNR()
% tic
%% 得到风电数据
global POSITIONS;
[Wind_P,Wind_Q,Possibility]=PEM_WindSpeed;
POSITIONS=[13,21,24,31]';
positions=POSITIONS;

%% 问题初始化
% CostFunction=@(x) shell(x);      % Cost Function
CostFunction=@(x) PEM_ObjFunValue(x,Wind_P,Wind_Q,positions,Possibility);%成本函数
nVar=5;             % Number of Decision Variables，In DNR,it's number of open branches
VarSize=[1 nVar];   % Size of Decision Variables Matrix
A = [18 19 20 33 7 6 5 4 3 2 0 0 0 0 0 0
     9 10 11 12 13 14 34 0 0 0 0 0 0 0 0 0
     33 21 35 11 10 9 8 0 0 0 0 0 0 0 0 0
     6 7 8 34 15 16 17 36 32 31 30 29 28 27 26 25
     3 4 5 6 25 27 28 37 24 23 22 0 0 0 0 0]';             %这里有个转置符号
p=size(A,2);        %自变量的维数
maxP=sum(A~=0,1);
minP=ones(1,p);
s=50;               %细菌的数量
Nc=1;              %趋化步骤次数
Ns=3;               %趋化中移动的次数
Nre=8;              %复制步骤的次数        这两个步骤越多越好
Ned=8;              %迁徙事件的次数        这两个步骤越多越好
Sr=s/2;             %每次迁徙中细菌消亡的数目
Ped=0.25;           %迁徙概率
c=2;                %每个细菌的步长
nGrid=5;            % Number of Grids per Dimension
alpha=0.1;          % Inflation Rate
NumHV=0;
gamma=2;            % Deletion Selection Pressure
nRep=5000;           %外部存储器的容量
rr=0.5;              %交叉率
r=[1,1,1,1,14];
%% 

empty_particle.Position=[];
empty_particle.Index=[];
empty_particle.Cost=[];
empty_particle.J=[];
empty_particle.Delta=[];
empty_particle.IsDominated=[];          %占主导地位的
empty_particle.GridIndex=[];
empty_particle.GridSubIndex=[];
% empty_particle.Best.Positio=[];        %先定义一些，以便后续升级
% empty_particle.Best.Cost=[];
Tempbacterial=empty_particle;
bacterial=repmat(empty_particle,s,1);

for i=1:s
    bacterial(i).Position=[10,2,1,6,11];
    bacterial(i).Index=transP(bacterial(i).Position);
    bacterial(i).Cost=CostFunction(bacterial(i).Index);
end

bacterial=DetermineDomination(bacterial);       %确定统治

rep=bacterial(~[bacterial.IsDominated]);

Grid=CreateGrid(rep,nGrid,alpha);   %建立网格

parfor i=1:numel(rep)                  %该处可以加parfor
    rep(i)=FindGridIndex(rep(i),Grid);
end
rep=delerep(rep);

%% Main Loop
count=0;
cc=50000;
% 迁徙循环
for ell=1:Ned
    if count>cc
        break;
    end
    
    % 复制循环
    for K=1:Nre
        if count>cc
            break;
        end
        
        %趋向性循环
        for j=1:Nc
            if count>cc
                break;
            end
            
            for i=1:s
                if count>cc
                    break;
                end
                bacterial(i).Delta=round(unifrnd(-c*ones(1,p),c*ones(1,p),1,p));        %本题目为离散变量，所以这里产生单位方向
                Tempbacterial.Position=bacterial(i).Position+bacterial(i).Delta;
                for dim=1:p
                    if Tempbacterial.Position(dim)<minP(dim)
                        Tempbacterial.Position(dim)=minP(dim);
                    end
                    if Tempbacterial.Position(dim)>maxP(dim)
                        Tempbacterial.Position(dim)=maxP(dim);
                    end
                end
                Tempbacterial.Index=transP(Tempbacterial.Position);
                Tempbacterial.Cost=CostFunction(Tempbacterial.Index);
                count=count+1;
                m=0;
                while m<Ns
                    m=m+1;
                    if Better(Tempbacterial,bacterial(i))  %如果临时的比细菌1更好
                        bacterial(i).Position=Tempbacterial.Position;
                        bacterial(i).Index=Tempbacterial.Index;
                        bacterial(i).Cost=Tempbacterial.Cost;
                        Tempbacterial.Position=bacterial(i).Position+bacterial(i).Delta;
                        for dim=1:p
                            if Tempbacterial.Position(dim)<minP(dim)
                                Tempbacterial.Position(dim)=minP(dim);
                            end
                            if Tempbacterial.Position(dim)>maxP(dim)
                                Tempbacterial.Position(dim)=maxP(dim);
                            end
                        end
                        Tempbacterial.Index=transP(Tempbacterial.Position);
                        Tempbacterial.Cost=CostFunction(Tempbacterial.Index);
                        count=count+1;
                    else
                        m=Ns;
                    end
                end
            end
        end
        
        % 更新存储器
        bacterial=DetermineDomination(bacterial);
        rep=[rep ; bacterial(~[bacterial.IsDominated])];
        rep=DetermineDomination(rep);
        rep=rep(~[rep.IsDominated]);
        rep=delerep(rep);
        Grid=CreateGrid(rep,nGrid,alpha);  
        for i=1:numel(rep)                          %numei为返回数组元素的数目,该处可以加parfor
            rep(i)=FindGridIndex(rep(i),Grid);
        end
        if numel(rep)>nRep                      %如果外部存储器满了
            Extra=numel(rep)-nRep;
            for e=1:Extra
                rep=DeleteOneRepMemebr(rep,gamma);
            end       
        end
        NumHV=NumHV+1;
        hv_rep_cost=[rep.Cost]';
        HV(NumHV)=mexPPPA( hv_rep_cost,r,10000, 6);
%         SP(NumHV)=spacing3d(rep); 
        
        %复制部分代码
        % 删除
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
                    Pos=[Pos,rep(I(1)).Position(i2)];
                else
                    Pos=[Pos,rep(I(2)).Position(i2)];
                end
            end
%             bacterial(Sr+i).Position=round(rr*bacterial(I(1)).Position+(1-rr)*bacterial(I(2)).Position);
            bacterial(Sr+i).Position=Pos;
            bacterial(Sr+i).Index=transP(bacterial(Sr+i).Position);
            bacterial(Sr+i).Cost=CostFunction(bacterial(Sr+i).Index);
        end
    end
    % 迁徙部分程序
    for i=1:s
        if Ped>rand()           
            bacterial(i).Position= round(unifrnd(ones(1,p),maxP,1,p));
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

% subplot(3,1,2);
% plot(1:it,SP);
% xlabel('iteraton');
% ylabel('SP');
% subplot(3,1,3);
% plot(1:it,MED);
% xlabel('iteraton');
% ylabel('MED');    
   

nrep=numel(rep);
% toc
end
% save BFOrep rep;
% save BFOrep16 rep;