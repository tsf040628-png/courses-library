%% （x帕累托占优y时返回1，否则返回0）如果前一个粒子的所有项都不小大后一个粒子的所有项，而且至少有一项是小于后一个粒子的，则返回1，否则返回0；
%%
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
%%

function b=Dominates(x,y)

    if isstruct(x)
        x=x.Cost;
    end
    
    if isstruct(y)
        y=y.Cost;
    end
    
    %x dominate y
    b=all(x<=y) && any(x<y);

end