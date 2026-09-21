%% 建立网格，依据三个目标函数的最大最小值均匀划分网格，区间数等于nGrid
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

function Grid=CreateGrid(pop,nGrid,alpha)

    c=[pop.Cost];
    
    cmin=min(c,[],2);       %按列找到c中最小的那一列
    cmax=max(c,[],2);       %按列找到c中最大列
    
    dc=cmax-cmin;           %最大与最小的差值
    cmin=cmin-alpha*dc;     %膨胀
    cmax=cmax+alpha*dc;
    
    nObj=size(c,1);         %计算c的行数
    
    empty_grid.LB=[];       %初始化grid
    empty_grid.UB=[];
    Grid=repmat(empty_grid,nObj,1);
    
    for j=1:nObj
        
        cj=linspace(cmin(j),cmax(j),nGrid+1);       %在cmin与cmax之间（包括cmin，cmax）等距生成nGrid+1个点
        
        Grid(j).LB=[-inf cj];               %在下界之下添加一个负无穷
        Grid(j).UB=[cj +inf];               %在上界之上添加一个正无穷
        
    end

end