%%基于GridSublndex（网格）为粒子设置GridIndex值，计算粒子的三个目标维度分别处于哪个网格之中，并为所有的网格（w1*w2*w3）一个编号，确定该粒子所在网格组合的编号
% Copyright (c) 2015, Yarpiz (www.yarpiz.com)
% All rights reserved. Please read the "license.txt" for license terms.
%
% Project Code: YPEA121
% Project Title: Multi-Objective Particle Swarm Optimization (MOPSO)
% Publisher: Yarpiz (www.yarpiz.com)
% 
% Developer: S. Mostapha Kalami Heris (Member of Yarpiz Team)
% 
% Contact Info: sm.kalami@gmail.com, info@yarpiz.com
%

function particle=FindGridIndex(particle,Grid)

    nObj=numel(particle.Cost);
    
    nGrid=numel(Grid(1).LB);
    
    particle.GridSubIndex=zeros(1,nObj); %初始化
    
    for j=1:nObj
        %k = find(X,n,direction)（其中 direction 为 'last'）
        %查找与 X 中的非零元素对应的最后 n 个索引。
        %direction 的默认值为 'first'，即查找与非零元素对应的前 n 个索引。
        particle.GridSubIndex(j)=...
            find(particle.Cost(j)<Grid(j).UB,1,'first');  
        
    end

    particle.GridIndex=particle.GridSubIndex(1);
    %给每个子区域一个序号power(9,nObj)个区域
    %{
    4 8 12 16
    3 7 11 15
    2 6 10 14
    1 5  9 13
    %}
    for j=2:nObj
        particle.GridIndex=particle.GridIndex-1;
        particle.GridIndex=nGrid*particle.GridIndex;
        particle.GridIndex=particle.GridIndex+particle.GridSubIndex(j);
    end
    
end