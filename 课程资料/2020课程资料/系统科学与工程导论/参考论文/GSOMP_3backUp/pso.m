% function his = pso(fname,NDim,MaxIter)%
clear;

fname = @shell;
NDim = 24;
MaxIter =500;



Bound = fname();

%function [fbestval,bestparticle] = psomo(fname,NDim,MaxIter,wei,Bound);

%function [fbestval,bestparticle,phis] = PSOconstriction(fname,bound,vmax,NDim,MaxIter)
%                          
%   Run a PSO algorithm
%   
%Input Arguments:
%   fname       - the name of the evaluation .m function
%   bounds      - a matrix of upper and lower bounds on the variables
%   vmax        - maximum velocity
%   NDim        - dimension of the evalation function
%   MaxIter     - maximum iteration


% Modified Particle Swarm Optimization for Matlab  
% Copyright (C) 2002 Shan He, the University of Liverpool
% Intelligence Engineering & Automation Group

ploton=0;
flag=0;
iteration = 0;
%MaxIter =1000;  % maximum number of iteration
PopSize=48;     % population of particles
%NDim=10;         % Number of dimension of search space
    w=1;
    c1=2.05;
    c2=2.05;
gbest = zeros(NDim,PopSize);
% Defined lower bound and upper bound.
LowerBound = zeros(NDim,PopSize);
UpperBound = zeros(NDim,PopSize);
for i=1:PopSize
    LowerBound(:,i)=Bound(:,1);
    UpperBound(:,i)=Bound(:,2);
end
DResult = 0;    % Desired results
population =  rand(NDim, PopSize).*(UpperBound-LowerBound) + LowerBound;     % Initialize swarm population
vmax = ones(NDim,PopSize);

for i=1:NDim
    vmax(i,:)=(UpperBound(i,:)-LowerBound(i,:))/10;
end
velocity = vmax.*rand(1);      % Initialize velocity


% Evaluate initial population
for i = 1:PopSize,
    fvalue(i) = fname(population(:,i));
end

pbest = population;   % Initializing Best positions¡¯ matrix
fpbest = fvalue;      % Initializing the corresponding function values
% Finding best particle in initial population
[fbestval,index] = min(fvalue);    % Find the globe best   

%population = population + velocity;
while(iteration < MaxIter)
    iteration = iteration +1;
       

    R1 = rand(NDim, PopSize);
    R2 = rand(NDim, PopSize);

    
    % Evaluate the new swarm
    for i = 1:PopSize,
        fvalue(i) = fname(population(:,i));
        fprintf('%d',i);
    end
    % Updating the pbest for each particle

    % Updating the pbest for each particle
    changeColumns = fvalue < fpbest;
    pbest(:, find(changeColumns)) = population(:, find(changeColumns));     % find(changeColumns) find the columns which the values are 1
    fpbest = fpbest.*( ~changeColumns) + fvalue.*changeColumns;    
        
    % Updating index 
    [fbestval, index] = min(fpbest);
    

    for i=1:PopSize
        gbest(:,i) = population(:,index);
    end

    velocity = w*(velocity + c1*R1.*(pbest-population) + c2*R2.*(gbest-population));
    
    velocity=(velocity<-vmax).*(-vmax)+(velocity>vmax).*(vmax)+(velocity>-vmax&velocity<vmax).*velocity;
    
    
    % Update the swarm particle
    population = population + velocity;
    
    % Prevent particles from flying outside search space
    population(population>UpperBound)=UpperBound(population>UpperBound);                % crop to upper range
    population(population<LowerBound)=LowerBound(population<LowerBound);                % crop to lower range   
    
     % plot best fitness
%      Best(iteration) =fbestval;
%      plot(log10(Best),'ro');xlabel('generation'); ylabel('log10(f(x))');
%      text(0.5,0.95,['Best = ', num2str(Best(iteration))],'Units','normalized');   
%      drawnow;    
   fprintf('%d\t%i\n',iteration,fbestval);
   his(iteration) = fbestval;
end  
   plot(his,'g');

   xlabel('Iteration');
   ylabel('Fvalue');
   hold on;


% 
% flag = 0;
% fname = @shell;
% NDim = 24;
% MaxIter =3000;
% 
% iteration = 0;
% PopSize=48;
% 
%  
% 
% 
% initial_angle = pi/4.*ones(NDim-1,PopSize);
% angle = initial_angle;
% leftangle = angle;
% rightangle = angle;
% 
% Bound = fname();
% % Defined lower bound and upper bound.
% LowerBound = zeros(NDim,PopSize);
% UpperBound = zeros(NDim,PopSize);
% for i=1:PopSize
%     LowerBound(:,i) = Bound(:,1);
%     UpperBound(:,i) = Bound(:,2);
% end
% 
% 
% population = rand(NDim, PopSize).*(UpperBound-LowerBound) + LowerBound;     % Initialize GSO population
% 
% vmax = ones(NDim,PopSize);
% for i = 1:NDim
%     vmax(i,:) = (UpperBound(i,:)-LowerBound(i,:));
% end
% l_max1 = norm(vmax(1:5,1));
% l_max2 = norm(vmax(6:11,1));
% l_max3 = norm(vmax(12:24,1));
% l_max1=repmat(l_max1,5,1);
% l_max2=repmat(l_max2,6,1);
% l_max3=repmat(l_max3,13,1);
% l_max =[l_max1;l_max2;l_max3];
% distance = l_max.*ones(NDim,1);
% % distance = l_max.*repmat(ones(1,PopSize),NDim,1);
% distance = repmat(distance,1,PopSize);% Constant a
% a = round(((NDim+1)^.5));
% 
% max_pursuit_angle = (pi/(a^2));
% max_turning_angle = max_pursuit_angle/2;
% 
% % Calculate initial directions from initial angles
% for j = 1:PopSize
%     direction(1,j) = (cos(angle(1,j)));
%     for i=2:NDim-1
%         direction(i,j) = cos(angle(i,j)).*prod(sin(angle(i:NDim-1,j)));
%     end
%     direction(NDim,j) = prod(sin(angle(1:NDim-1,j)));
% end
% 
% % Evaluate initial population
% for i = 1:PopSize,
%     fvalue(i) =fname(population(:,i));
% end
% 
% % Prevent memeber from flying outside search space
% % OutFlag = population<=LowerBound | population>=UpperBound;
% % population = population - OutFlag.*distance.*direction;
% 
% % Finding best memeber in initial population
% [fbestval,index] = min(fvalue);    % Find the globe best
% bestmember = population(:,index);
% 
% oldangle = angle;
% oldindex = index;
% badcounter = 0;
% 
% 
% 
% while(flag == 0) & (iteration < MaxIter)
% 
%  iteration = iteration +1;
% 
%     for j = 1:PopSize
%         R1 = randn(1);
%         R2 = rand(NDim-1,1);
%         R3 = rand(NDim, 1);
% 
%         
%         if j == index % Best member at as producer, it stops and searches.
%             distance(:,j)=l_max*R1;
%             
%             SamplePosition = [];
%             SampleAngle = [];
%             SampleValue = [];
%             SampleDirection = [];
%           
%             % If the producer cannot find a better area after $a$ iterations,
%             % it will turn its head back to zero degree
%             if badcounter>=a
%                 angle(:,j)=oldangle(:,j);
%             end
% 
%             % Save current fitness value to SamplePosition
%             SamplePosition = [SamplePosition,population(:,j)];
%             SampleAngle = [SampleAngle,angle(:,j)];
%             SampleValue = [SampleValue,fvalue(j)];
%             SampleDirection = [SampleDirection, direction(:,j)];
%             
%             % Look Straight
%             direction(1,j)=prod(cos(angle(1:NDim-1,j)));
%             for i=2:NDim-1
%                 direction(i,j)=sin(angle(i,j)).*prod(cos(angle(i:NDim-1,j)));
%             end
%             direction(NDim,j)=sin(angle(NDim-1,j));
%             
%             StraightPosition=population(:,j)+distance(:,j).*direction(:,j);   
%             Outflag=(StraightPosition>UpperBound(:,j) | StraightPosition<LowerBound(:,j));
%             StraightPosition=StraightPosition-Outflag.*distance(:,j).*direction(:,j);
%           
%             Straightfvalue = fname(StraightPosition);
%             SamplePosition = [SamplePosition,StraightPosition];
%             SampleAngle = [SampleAngle,angle(:,j)];
%             SampleValue = [SampleValue,Straightfvalue];
%             SampleDirection = [SampleDirection, direction(:,j)];
% 
%             % Look left
%             leftangle = angle(:,j) + max_pursuit_angle.*R2/2;  %look left
%             direction(1,j)=prod(cos(leftangle(1:NDim-1)));
%             for i=2:NDim-1
%                 direction(i,j)=sin(leftangle(i)).*prod(cos(leftangle(i:NDim-1)));
%             end
%             direction(NDim,j)=sin(leftangle(NDim-1));  
%             
%             LeftPosition=population(:,j)+distance(:,j).*direction(:,j); 
%             Outflag=(LeftPosition>UpperBound(:,j) | LeftPosition<LowerBound(:,j));
%             LeftPosition=LeftPosition-Outflag.*distance(:,j).*direction(:,j);
%             % Save the value to a vector SamplePosition
%             Leftfvalue =fname(LeftPosition);
%             SamplePosition = [SamplePosition,LeftPosition];
%             SampleAngle = [SampleAngle,leftangle(:)];
%             SampleValue = [SampleValue,Leftfvalue];
%             SampleDirection = [SampleDirection, direction(:,j)];
% 
%             % Look right
%             rightangle = angle(:,j) - max_pursuit_angle.*R2/2; %look right 
%             direction(1,j)=prod(cos(rightangle(1:NDim-1)));
%             for i=2:NDim-1
%                 direction(i,j)=sin(rightangle(i)).*prod(cos(rightangle(i:NDim-1)));
%             end
%             direction(NDim,j)=sin(rightangle(NDim-1));   
%             
%             RightPosition=population(:,j)+distance(:,j).*direction(:,j);
%             Outflag=(RightPosition>UpperBound(:,j) | RightPosition<LowerBound(:,j));
%             RightPosition=RightPosition-Outflag.*distance(:,j).*direction(:,j);
%             % Save the value to a vector SamplePosition
%             Rightfvalue =fname(RightPosition);
%             SamplePosition = [SamplePosition,RightPosition];
%             SampleAngle = [SampleAngle,rightangle(:)];
%             SampleValue = [SampleValue,Rightfvalue];
%             SampleDirection = [SampleDirection, direction(:,j)];
%             
%             % sample 4 points and fly/stay to/at the best position
%             [fbestdirctionval, best_position_ID] = min(SampleValue);
%             population(:,j) = SamplePosition(:,best_position_ID);
% 
% 
%             if best_position_ID ~= 1   % if the producer finds a better place (1 means current position)
%                 angle(:,j) = SampleAngle(:,best_position_ID);
%                 oldangle(:,j) = angle(:,j);
%                 badcounter = 0;
%             else                    % if the producer stays
%                 badcounter = badcounter+1;
%                 angle(:,j) =  angle(:,j) + max_turning_angle.*R2; % Turn and sample a new direction
%             end
% 
% 
%         else
% 
%             angle(1:NDim-1,j) = angle(1:NDim-1,j) + max_turning_angle.*R2;           
% 
%             if rand(1)>.2
%                 % Scroungers' behaviour
%                 distance(:,j) = R3.*(bestmember-population(:,j));
%                 population(:,j) = population(:,j) + distance(:,j);
%             else
%                 % Rangers' behaviour 
%                 distance(:,j)=l_max.*repmat(a*R1,NDim,1);
%                 % direction calculation
%                 direction(1,j)=(cos(angle(1,j)));
%                 for i=2:NDim-1
%                     direction(i,j)=cos(angle(i,j)).*prod(sin(angle(i:NDim-1,j)));
%                 end
%                 direction(NDim,j)=prod(sin(angle(1:NDim-1,j)));
%                 population(:,j) = population(:,j) + distance(:,j).*direction(:,j);
%             end
%         end
%         
% 
%     end
% 
%     % Prevent members except producer from flying outside search space
%     OutFlag = population<=LowerBound | population>=UpperBound;
%     population = population - OutFlag.*distance.*direction;
% 
%     % Evaluate the new group members
%     for i = 1:PopSize
%         fvalue(i) =fname(population(:,i));
%     end
% 
%     % Updating index
%     [fbestval, index] = min(fvalue);
%     bestmember=population(:,index);
%     fprintf('%d\t%i\n',iteration,fbestval);
%     hisGSO(iteration) = fbestval;
% %     CD(iteration)=fbestval;
%    
% end
%    plot(1:MaxIter,hisGSO);
%    xlabel('Iteration');
%    ylabel('Fvalue');
%    hold on;


