function [MaxtoMin,min_Fitness,max_Fitness,Best_Decision] = Fuzzy_5obj(Lamda,Population)
%UNTITLED 此处显示有关此函数的摘要
%   此处显示详细说明

% 获取种群大小
[Sizex,Sizey] = size(Population); 

if nargin == 1
    Lamda = ones(Sizey,1)*(1/Sizex);
end

%% 归一化,个体大小
for i=1:Sizey   
    One_Pupulation(:,i)=Population(:,i)/sum(Population(:,i)); % 原始矩阵归一化 
end
%此处直接使用max和min也是逐列取max/min值
max_population = max(Population);
min_population = min(Population);

%% 计算种群的“模糊适应度”-归一化
Fitness = zeros(Sizex,1);
for i = 1:Sizex
    for j = 1:Sizey
        Fitness(i) = Fitness(i) + Lamda(j)*(max_population(j)-One_Pupulation(i,j))/(max_population(j)-min_population(j));
    end
end
%Fitness = Fitness/sum(Fitness);

%% 排序，返回选定的个体，最佳Fitness，最差Fitness,最好最坏的差值
%Index_min = min(Sizex,LimitLength);
[~,IndexSet]=sort(Fitness,'descend');
Best_Decision = Population(IndexSet(1),:);
min_Fitness  = min(Fitness);
max_Fitness  = max(Fitness);
MaxtoMin = max_Fitness - min_Fitness;
end

