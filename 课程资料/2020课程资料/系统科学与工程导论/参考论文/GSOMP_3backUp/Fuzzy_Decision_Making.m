function [New_Population,Fitness] = Fuzzy_Decision_Making(Population,TargetSize,Bias)
%SY.HE
%896337564@qq.com
%11.17
%Fuzzy思想进行聚类以削减ParetoSet中解的个数
%引用文章：Multiobjective Particle Swarm Algorithm With Fuzzy Clustering for Electrical Power Dispatch
%文章中未给出的方法，使用FCM的思想解决
%   输入变量：
%       Population:种群大小为[Px,Py]，表示存在Px个个体，每个个体Py维
%       TargetSize:目标种群大小，在此取object的个数
%       Bias:乘上的系数
%   返回变量：
%       New_Population:调整后的新种群，大小为[TargetSize,Py]
%       Fitness：计算返回的适应度

%% 初始化阶段
[Px,Py] = size(Population);
%迭代100次
T = 100;
%隶属度初始化-归一化
Membership0 = rand(TargetSize,Px);
for i=1:Px
    Membership0(:,i) = Membership0(:,i)/sum(Membership0(:,i));
end
Membership(TargetSize,Px) = 0;
ClasterHead(TargetSize,Py) = 0;
%距离初始化
Distance(TargetSize,Px) = 0;
%迭代次数初始化
iter = 0;
%系数初始化
if(nargin == 2)
    for i = 1:TargetSize
        Bias(i) = 1/TargetSize;
    end
end

%% 归一化数据
for i=1:Py
    Population(:,i) = Population(:,i)/sum(Population(:,i));
end
while(iter < T)
    %% 进行聚类-迭代方式
    iter = iter + 1;
    MembershipM = Membership0.^2;
    New_Population = MembershipM*Population./(ones(Py,1)*sum(MembershipM,2));
    %% 更新距离
    for i=1:TargetSize
        for j= 1:Px
            Distance(i,j) = 1/sqrt(sum((Population(j,:)-ClasterHead(i,:)).^2));
        end
    end
    
    %% 满足聚类条件：将聚类中心加入NewPopulation中
    if(norm()<Target_persion)
end
end
