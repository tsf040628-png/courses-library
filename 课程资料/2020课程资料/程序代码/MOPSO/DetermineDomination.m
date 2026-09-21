%% 确定粒子是否被统治，当前一个粒子与后一个粒子相比，较劣者的被统治标志位设为1；（此标志位为0说明该粒子比两边的粒子帕累托占优）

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

function pop=DetermineDomination(pop)
%是否被支配
nPop=numel(pop);
    
    for i=1:nPop
        pop(i).IsDominated=false;
    end
    
    for i=1:nPop-1
        for j=i+1:nPop
            
            if Dominates(pop(i),pop(j))         %如果前一个粒子优于后一个粒子，
               pop(j).IsDominated=true;         %则后一个粒子的被统治标记记为ture
            end
            
            if Dominates(pop(j),pop(i))         %如果前一个粒子劣于后一个粒子，
               pop(i).IsDominated=true;         %则前一个粒子的被统治标记记为ture
            end
            
        end
    end

end


