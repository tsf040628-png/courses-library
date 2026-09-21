%% 使x的随机一位产生一个随机的变异，并返回变异之后所对应的之路号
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

function [pnew,xnew]=Mutate_DNR(x,pm,VarMin,A)
% x is the index of node
% p is position of open branch
    nVar=numel(x);
    j=randi([1 nVar]);
    VarMax = length(nonzeros(A(:,j)));

    dx=pm*(VarMax-VarMin);
    
    lb=x(j)-dx;
    if lb<VarMin
        lb=VarMin;
    end
    
    ub=x(j)+dx;
    if ub>VarMax
        ub=VarMax;
    end
    
    xnew=x;
    xnew(j)= ceil(unifrnd(lb,ub));
    pnew = [];
    for j=1:nVar
        pnew(j) = A(xnew(j),j);
    end

end