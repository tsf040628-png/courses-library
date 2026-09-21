function [fgbest,pop] = PBO_localsearch(fname,NDim,MaxIter,pop)
% % % Parallel Particle Swarm
% % Revision:- 10/03/2007
% 
% 
% % Function defination 
% 
% % clear;
% % fname = @f1s;
% % NDim = 30;
% % MaxIter = 50000;


% clear;
% flag = 0;
% fname = @shell;
% NDim = 24;
% MaxIter =100;

his = zeros(MaxIter,1);

wini = ones(NDim,1).*.3;       % Initial inertia weight (vector) Not test the setting yet
c1 = [0.05 1];                  % Pseudo particle attraction factor (random choose in the optimization)
                                % When c1 = 1, Pseudo particle moves far
                                % away from particle. The operation the
                                % same as mutation.
                                % When c1 = 0.05, Pseudo particle moves
                                % around particle. A gradient can be
                                % calculated to adjust the inertia weight
                                % vector w
c2 =7;                      % The global attraction factor as PSO


Bound=eval('shell');


LowerBound = zeros(NDim,1);
UpperBound = zeros(NDim,1);
% for i=1:NDim
%     LowerBound(i,:) = Bound(:,1);
%     UpperBound(i,:) = Bound(:,2);
% end
LowerBound = Bound(:,1);
UpperBound = Bound(:,2);

vmaxpbopbo = (UpperBound-LowerBound)/1000;    % Maxima speed (can be adjusted)
velocity = vmaxpbopbo.*rand(1);               % Initial speed in each dimension
% fvalue =fname(pop);
exexutefunction=strcat(fname,'(pop)');
% Evaluate initial population
fvalue = eval(exexutefunction);
gbest = pop;   
fgbest = fvalue;      

iteration = 0;
flag  = 0;
%MutDim = 0;
bgdim = 1;
mindis = inf;

while (flag == 0) && (iteration < MaxIter)

    iteration = iteration +1;   
    w = wini;                   % load the initial inertia weight vector
    R2 = rand(NDim, 1);         
    
    MutDim = ceil(rand*NDim);       % Choose a dimension to mutation or calculate the gradient
%     if MutDim < NDim
%         MutDim = MutDim+1;
%     else
%         MutDim = 1;
%     end
    fpop = pop;
    dis = c1(ceil(2*rand))*(1-2*rand)*(UpperBound(MutDim)-LowerBound(MutDim));
    fpop(MutDim) = fpop(MutDim)+dis; % Move the position
    fpop(ceil(rand*NDim)) = fpop(bgdim);
    
    fpop(fpop>UpperBound)=UpperBound(fpop>UpperBound);               % Boundary check
    fpop(fpop<LowerBound)=LowerBound(fpop<LowerBound);   
    exexutefunction=strcat(fname,'(fpop)');
% Evaluate initial population
pvalue = eval(exexutefunction);
%     pvalue =fname(fpop);           % Evaluate the pseudo particle
    if pvalue < fgbest            
        fgbest = pvalue;            
        gbest = fpop;
    end
    if pvalue > fvalue
        velocity(MutDim) = velocity(MutDim)+(pvalue-fvalue)/dis;       % Accelerate the particle
    else
        velocity(MutDim) = velocity(MutDim)-(pvalue-fvalue)/dis;       % Gradient is nagative or Pseudo particle false, go back through gradient
    end  
    cdis = abs(pvalue-fvalue);
    if cdis < mindis
        bgdim = MutDim;
    end
    
exexutefunction=strcat(fname,'(pop)');
% Evaluate initial population
fvalue = eval(exexutefunction);           % Evaluate the particle
    his(iteration) = fgbest;
    if fvalue < fgbest      
        fgbest = fvalue;                % Update global best
        gbest = pop;
    end
    
    velocity = w.*(velocity + c2*R2.*(gbest-pop));        % Velocity adjuest
    velocity=(velocity<-vmaxpbopbo).*(-vmaxpbopbo)+(velocity>vmaxpbopbo).*(vmaxpbopbo)+(velocity>-vmaxpbopbo&velocity<vmaxpbopbo).*velocity; % Check maxima speed
    pop = pop + velocity;                               % Update particle position
    pop(pop>UpperBound)=UpperBound(pop>UpperBound);     % Check boundary          
    pop(pop<LowerBound)=LowerBound(pop<LowerBound);  
    fprintf('%d\t%f\n',iteration,fgbest);
 
    
end  
