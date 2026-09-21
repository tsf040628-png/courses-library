% function his = pso(fname,NDim,MaxIter)%
clear;
fname = @shell;
NDim = 24;
MaxIter =500;
PopSize=50;     % population of particles
%NDim=10;         % Number of dimension of search space
wmax=0.9;
wmin=0.4;

%     w=0.73;
    c1=0.5;
    c2=0.5;
Bound = fname();
LowerBound = zeros(NDim,PopSize);
UpperBound = zeros(NDim,PopSize);
for i=1:PopSize
    LowerBound(:,i)=Bound(:,1);
    UpperBound(:,i)=Bound(:,2);
end
his_PSO1 = zeros(100,1);
TotalFuel1=zeros(100,1);
SumVoltageDeviations1=zeros(100,1);
Lmax1=zeros(100,1);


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
for jj=1:100

ploton=0;
flag=0;
iteration = 0;
%MaxIter =1000;  % maximum number of iteration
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
    w=wmax-(wmax-wmin)*iteration/(MaxIter-1);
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
    bestmember=population(:,index);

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
   Ahis(iteration) = fbestval;
end 
   his_PSO1(jj,1)=fbestval;
   [TotalFuel, SumVoltageDeviations, Lmax, Vlim, Qglim] = calpfnew('case30test',bestmember)
   TotalFuel1(jj,1)=TotalFuel;
   SumVoltageDeviations1(jj,1)=SumVoltageDeviations;
   Lmax1(jj,1)= Lmax;
%    plot(Ahis,'y');
%    xlabel('Iteration');
%    ylabel('Fvalue');
%    hold on;
end