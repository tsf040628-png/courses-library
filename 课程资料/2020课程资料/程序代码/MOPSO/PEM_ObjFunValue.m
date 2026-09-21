function [EY,genPG]=PEM_ObjFunValue(x,P,Q,positions,Possibility)
%利用点估计法计算目标函数值的均值
%输入变量
%x(1*5 double) 控制变量，每个回路断开的支路号
%positions （4*1）风机安装的节点位置
%P(4*8)  8个待估计点风速对应的有功出力
%Q(4*8)  8个待估计点风速对应的无功出力
%Possibility(1*8)  8个待估计点对应的概率密度
%输出变量
%EY:利用点估计所得的目标函数的均值(numObject,1)
%genPG：该种情况下对应的发电机有功输出（1*1）
P=0.5*P;
Q=0.5*Q;
numObject=5;%目标函数数
EY=zeros(numObject,1);%初始化目标的均值
data=loadcase(case33);%读入数据
Pd = sum(data.bus(:,3));%计算所有节点的有功负荷之和
tanfai=0.3287;%弃风时P和Q的关系
BadValue=[1;1;1;1;14];%存在环路、孤岛或者潮流未能收敛时的目标函数值
dm=16;em=0.038;              % 计算成本函数时会用到
%       valve= [18 0.037    % d和e 的取值，但该处只有一个电机，所以任选一个即可
%               16 0.038 
%               14 0.04 
%               12 0.045 
%               13 0.042 
%               13.5 0.041];
%%
%判断有无环路和孤岛
branch=data.branch;%支路参数
n_branch=37;%支路数
n_bus=33;%节点数
matrix=zeros(n_branch,n_bus);
from_bus = branch(:,1);%支路首端节点
to_bus = branch(:,2);%支路末端节点
for i=1:n_branch
    matrix(i,from_bus(i))=1;
    matrix(i,to_bus(i))=1;
end %matrix矩阵每一行带表一条支路，每列代表一个节点，支路首末端节点对应元素为1，其余为0

hop=loadcase(case33) ;
%x=[5 9 9 26 37];           % 调试python专用
for i=1:size(x,2)%每个回路都断开一条支路
hop.branch(x(1,i),11)=0;%断开该支路
%hop.branch的11列：initial branch status, 1- in service, 0-out of service：该支路是否投入运行
%将x对应支路的hop.branch对应的支路设为不投入运行，其余支路都投入运行
matrix(x(1,i),:)=0;
%把对应的支路的那一行归零
end
%result = runpf(hop);     % 调试python专用
%result.success           % 调试python专用

matran=matrix;
for j=1:length(matrix(1,:)) %共有length(matrix(1,:))=33个节点 
    for i=1:length(matrix(1,:))
        if sum(matran(:,i))==1 %如果节点i仅连接了一条支路
            row=find(matran(:,i));%row=节点i所连的支路号row
            matran(row,:)=0; %将对应支路去掉（matran所对应的行归零）
        end
    end
end
%%
%对每个估计点计算目标函数的估计值
if sum(sum(matran))==0%如果不存在环路和孤岛
    tmpres = zeros(numObject,size(P,2));%列表示一个估计点的目标函数值，行表示一种目标函数
    gen_pg=zeros(1,size(P,2));
    hop.gen(9)=Pd*0.8;%gen(9):发电机组允许输出的最大有功功率设为所有节点的负荷之和的0.8
    hop.gen(10)=Pd*0.6;%g(10):发电机组允许输出的最小有功功率
    parfor m=1:size(P,2)%第m个估计点
        temphop = hop;
        counts=0;%初始化弃风次数
        temphop.bus(positions,3) = temphop.bus(positions,3)-P(:,m);%修改装有风机节点的负荷有功功率（原负荷有功功率-风机有功输出）
        temphop.bus(positions,4) = temphop.bus(positions,4)-Q(:,m);%修改装有风机节点的负荷有功功率（原负荷有功功率-风机有功输出）
        result = runpf(temphop);%执行牛顿潮流计算
        cur=0;%初始化弃风量
        Ploss = sum(result.branch(:,14)+result.branch(:,16));%计算网损
        while(( result.gen(2) < Pd*0.6|| result.success==0 ))%如果牛顿潮流计算未能收敛或者发电及有功输出小于0.6负荷
            temphop.bus(positions,3) = temphop.bus(positions,3)+P(:,m)*0.025*2;
            temphop.bus(positions,4) = temphop.bus(positions,4)+P(:,m)*0.025*tanfai*2;%进行弃风
            cur=cur+sum(P(:,m))*0.025*2;%累加弃风量
            result = runpf(temphop);%重新进行潮流计算
            Ploss = sum(result.branch(:,14)+result.branch(:,16));%重新计算网损
            counts=counts+1;
            if(any(counts>=40))
                break;%如果弃风次数大于40，则不再进行弃风
            end
        end
        %计算电压稳定L指标
        Lmax=maxLindex(temphop,result);
        %计算发电成本
        gencost=[2.0000 0 0 3.0000 0.0525 5.2500 0];%发电机成本系数
%         temp=sum(totcost(gencost, result.gen(:,2)));
        fuelcost=sum(totcost(gencost, result.gen(:,2)))+abs( dm*sin(em*(0.6*Pd-result.gen(:,2)))    ) ;%计算发电成本
        %计算风电消纳
%         wind=Ploss+Pd-result.gen(2);%风电消纳=网损+负荷有功-发电机有功输出
        %计算电压偏差
        PQ=sum(abs(1-result.bus(:,8)))/32;%result.bus(:,8)节点电压幅值（标幺值）
        if(result.success==1&&result.gen(2) > Pd*0.6)%如果潮流计算收敛且发电机出力符合限制
            %计算该种情况下的Pk,j*h(X),由于仅需要使用均值EY，故不需要计算(h(X))^2
            tmpres(:,m)=[cur*Possibility(m);PQ*Possibility(m);Ploss*Possibility(m);Lmax*Possibility(m);fuelcost*Possibility(m)];
            gen_pg(m)=result.gen(:,2)*Possibility(m);%第m中情况下的发电机有功输出
        else %潮流计算未能在有限次弃风下收敛
            tmpres(:,m)=BadValue*Possibility(m);
            gen_pg(m)=2.41774*Possibility(m);%第m中情况下的发电机有功输出
        end
    end%第m个估计点
    EY=sum(tmpres,2);%累加8个估计点的h(X)*Pk,j
    genPG=sum(gen_pg);%对应的发电机出力
else%存在环路的情况
    EY=BadValue;
    genPG=2.41774;
end%判断是否存在环路

