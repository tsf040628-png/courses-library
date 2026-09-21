%% 细菌觅食算法

function [HV,SP,MD,nrep,rep,count]=BFOA2_DNR()
clear;clc;close all;



%% 问题初始化
nVar=5;    % Number of Decision Variables，In DNR,it's number of open branches
CostFunction=@(x) func(x,nVar);%成本函数
VarSize=[1 nVar];   % Size of Decision Variables Matrix
p=nVar;        %自变量的维数
minP=[-10 -10 -10 -10 -10].*3;
maxP=[10 10 10 10 10].*3;
s=500;               %细菌的数量
Nc=1;              %趋化步骤次数
Ns=1;               %趋化中移动的次数
Nre=4;              %复制步骤的次数        这两个步骤越多越好
Ned=4;              %迁徙事件的次数        这两个步骤越多越好
Sr=s/2;             %每次迁徙中细菌消亡的数目
Ped=0.25;           %迁徙概率
c=1;                %每个细菌的步长
nGrid=5;            % Number of Grids per Dimension
alpha=0.1;          % Inflation Rate
NumHV=0;
gamma=2;            % Deletion Selection Pressure

rr=0.5;              %交叉率


d_attract=0.055;        %细菌觅食优化算法的改进及应用研究  姓名：胡洁
h_repelent=0.055;
w_attract=0.105;
w_repelent=6;
%%

empty_particle.Position=[];
empty_particle.Cost=[];
empty_particle.J=[];
empty_particle.Delta=[];
empty_particle.J=[];
empty_particle.noi=[];                  %number of iterations
Tempbacterial=empty_particle;
bacterial=repmat(empty_particle,s,1);

for i=1:s
    bacterial(i).Position= unifrnd(minP(1,p),maxP,1,p);
    bacterial(i).Cost=CostFunction(bacterial(i).Position);
    bacterial(i).noi=0;
end
for i=1:s
    bacterial(i).J=health(bacterial(i),bacterial,d_attract,h_repelent,w_attract,w_repelent,s);
end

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
        itnow=(ell-1)*Nre+K
        %趋向性循环
        for j=1:Nc
            if count>cc
                break;
            end
            s=size(bacterial,1);
            for i=1:s
                        if size(bacterial,1) < 10
            break;
        end
                if count>cc
                    break;
                end
                bacterial(i).Delta=unifrnd(-c*ones(1,p),c*ones(1,p),1,p);        %本题目为离散变量，所以这里产生单位方向
                bacterial(i).noi=itnow;
                Tempbacterial.Position=bacterial(i).Position+bacterial(i).Delta;
                for dim=1:p
                    if Tempbacterial.Position(dim)<minP(dim)
                        Tempbacterial.Position(dim)=minP(dim);
                    end
                    if Tempbacterial.Position(dim)>maxP(dim)
                        Tempbacterial.Position(dim)=maxP(dim);
                    end
                end
                Tempbacterial.Cost=CostFunction(Tempbacterial.Position);
                Tempbacterial.J=health(Tempbacterial,bacterial,d_attract,h_repelent,w_attract,w_repelent,s);
                %                 Tempbacterial.noi=itnow;
                count=count+1;
                m=0;
                while m<Ns
                    m=m+1;
                    if Tempbacterial.J<bacterial(i).J  && Tempbacterial.Cost<bacterial(i).Cost   %如果临时的比细菌1更好
                        bacterial(i).Position=Tempbacterial.Position;
                        bacterial(i).Cost=Tempbacterial.Cost;
                        bacterial(i).J=Tempbacterial.J;
                        Tempbacterial.Position=bacterial(i).Position+bacterial(i).Delta;
                        for dim=1:p
                            if Tempbacterial.Position(dim)<minP(dim)
                                Tempbacterial.Position(dim)=minP(dim);
                            end
                            if Tempbacterial.Position(dim)>maxP(dim)
                                Tempbacterial.Position(dim)=maxP(dim);
                            end
                        end
                        Tempbacterial.Cost=CostFunction(Tempbacterial.Position);
                        Tempbacterial.J=health(Tempbacterial,bacterial,d_attract,h_repelent,w_attract,w_repelent,s);
                        count=count+1;
                    else
                        m=Ns;
                    end
                end
            end
        end
        %%%%%%%%%%%%%%复制部分代码
        
        
        for i=1:s
            temp(i)=bacterial(i).J;
        end
        [Y,I] = sort(temp);
       temp=[];
        besty(itnow)=bacterial(I(1)).Cost;
        bestx(itnow,:)=bacterial(I(1)).Position;
        
            bacterial(I(round(s/10*9):s))=[];
             s=size(bacterial,1);

               
    end
    % 迁徙部分程序
    for i=1:s
        if Ped>rand()
            bacterial(i).Position= unifrnd(ones(1,p),maxP,1,p);
            bacterial(i).Cost=CostFunction(bacterial(i).Position);
            bacterial(i).J=health(bacterial(i),bacterial,d_attract,h_repelent,w_attract,w_repelent,s);
            count=count+1;
        end
        
    end
    for i=1:s
        bacterial(i).J=health(bacterial(i),bacterial,d_attract,h_repelent,w_attract,w_repelent,s); %这里是应为每个细菌的health都收到整体的影响。
    end
    if ~mod(ell,1)
        clc;
        fprintf('%d generations completed\n',ell);
    end
end

%% Resluts   画图
figure(1);
plot(besty);
bestx(end,:)
besty(end)
min(besty)
end

% function f = func(x,D)      %D为维数
% sum = 0;
% for i = 1:D
%     sum = sum + x(i)^2;
% end
% f = sum;
% end