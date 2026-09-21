function [fbestval,bestparticle] = SPSO(fname,MaxIter)

% function [fbestval,bestparticle] = PSOnewOct28(fname,bound,vmax,NDim,MaxIter)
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
global iteration;
ploton=0;
flag=0;
iteration = 0;
oldbestval=0;
% Count how many times the best fitness is the same
samecounter=0; 
%MaxIter =1000;  % maximum number of iteration
PopSize=50;     % population of particles
%NDim=10;         % Number of dimension of search space
c1 = .5;       % PSO parameter C1
c2 = .5;       % PSO parameter C2
w=0.8;          % Inertia weigth
% decrease the inertia 
startwaight = .95;
endwaight = 0.8;
waightstep = (startwaight-endwaight)/MaxIter;

c3step = (.6 - 0.3)/MaxIter;

% Define boundary
%Bound=[20 80; 15 50; 10 35; 10 30; 12 40; [.95*ones(6,1) 1.1*ones(6,1)]; [.9*ones(4,1) 1.1*ones(4,1)]; [0*ones(9,1) 5*ones(9,1)]];
Bound = CalFitnessnew(fname);
% Get the number of dimension from boundary
NDim = length(Bound);
% Defined lower bound and upper bound.
lowerbound = zeros(NDim,PopSize);
upperbound = zeros(NDim,PopSize);
for i=1:PopSize
    lowerbound(:,i)=Bound(:,1);
    upperbound(:,i)=Bound(:,2);
end

population =  InitializePop(Bound, PopSize);    % Initialize swarm population
vmax=SetVmax(Bound, PopSize);
velocity = vmax.*rand(NDim, PopSize);      % Initialize velocity

stationary=ones(NDim, PopSize);

for i = 1:PopSize,
    [fvalue(i),SumVoltageDeviations,Vlim,Qglim]  = feval('CalFitnessnew', fname, population(:,i));
    while (sum(Vlim)>10e-7) 
        population(:,i)=rand(NDim, 1).*(Bound(:,2)-Bound(:,1)) + Bound(:,1); 
        [fvalue(i),SumVoltageDeviations,Vlim,Qglim]  = feval('CalFitnessnew', fname, population(:,i));
    end
end
% Evaluate initial population


pbest = population;   % Initializing Best positions matrix
fpbest = fvalue;      % Initializing the corresponding function values
% Finding best particle in initial population
[fbestval,index] = min(fvalue);    % Find the globe best   

while(flag == 0) & (iteration < MaxIter)
    iteration = iteration +1;
    w = startwaight - iteration*waightstep;
    %population=population;
    for i=1:PopSize
        gbest(:,i) = population(:,index);
    end
     
    for i=1:PopSize
        rparticle(:,i) = population(:,floor(PopSize*rand(1))+1);
    end 
    
    R1 = rand(NDim, PopSize);
    R2 = rand(NDim, PopSize);
    R3 = rand(NDim, PopSize);
    stationary=ones(NDim, PopSize);
    %stationary(:,index)=1;
    perservedvalue=fbestval;
    perservedparticle=population(:,index);

    c3 = 0.3+iteration*c3step;    
    velocity = w*velocity + c1*R1.*(pbest-population) + c2*R2.*(gbest-population) ;
    % Update the swarm particles
    population = population + velocity;
    %population(:,index)=perserve;
    
    
    % Prevent particles from flying outside search space
    OutFlag = population<=lowerbound | population>=upperbound;
    population = population - OutFlag.*velocity;
    
    for i = 1:PopSize
        [tempvalue,SumVoltageDeviations,Vlim,Qglim] = feval('CalFitnessnew', fname, population(:,i));
        if sum(Vlim)<10e-7 
            fvalue(i) = tempvalue;
        else
            population(:,i)=population(:,i)-(~OutFlag(:,i)).*velocity(:,i);
        end
    end
    % Evaluate the new swarm
    %for i = 1:PopSize,
        %fvalue(i) = feval('CalFitnessnew', fname, population(:,i));
        %end
    % Updating the pbest for each particle
    changeColumns = fvalue < fpbest;
    pbest(:, find(changeColumns)) = population(:, find(changeColumns));     % find(changeColumns) find the columns which the values are 1
    fpbest = fpbest.*( ~changeColumns) + fvalue.*changeColumns;             % update fpbest value if fvalue is less than fpbest

    % Count how many times the best value doesn't change.
    if floor(fbestval*10000)==oldbestval
        samecounter=samecounter+1;
    else
        oldbestval=floor(fbestval*10000);
        samecounter=0;
    end    
    
    % If best value doesn't change for 20 iterations, then terminate loop.
    if samecounter >= 100
        flag=1;
    end
    
    % Updating index 
    [fbestval, index] = min(fvalue);

    bestparticle = population(:,index);
    
    selection=1;
    for i=1:6
        selection=1+floor((PopSize-1)*rand(1));
        if perservedvalue<fbestval
            population(:,floor(selection))=perservedparticle;
        else
            population(:,floor(selection))=population(:,index);
        end
    end
     
     bestparticle = population(:,index);
     %velocity(:,index)=0;
     % plot best fitness
     Best(iteration) =fbestval;
     plot(Best,'ro');xlabel('generation'); ylabel('f(x)');
     text(0.5,0.95,['Best = ', num2str(Best(iteration))],'Units','normalized');   
     drawnow;    
     
end  

fbestval
[TotalFuel, SumVoltageDeviations, Lmax, Vlim, Qglim] = calpfnew(fname,bestparticle)


