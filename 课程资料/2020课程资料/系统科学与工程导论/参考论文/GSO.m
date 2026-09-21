% Group Search Optimizer algorithm in Matlab
% Copyright (C) 2004-2010 Intelligence Engineering and Industrial
% Automation Research Group, Department of Electricity 
% Engineering and Electronics, The University of Liverpool, UK
% Last modifed 23-03-2010

%function [fbestval,bestmember] = GSO(fname,NDim,MaxIter)

% function [fbestval,bestmember] = GSO(fname,NDim,MaxIter)
%
%   Run a Group Search Optimizer algorithm
%
% Input Arguments:
%   fname       - the name of the evaluation .m function
%   NDim        - dimension of the evalation function
%   MaxIter     - maximum iteration
clear;clc;close all;


Bound=[-10,-10,-10,-10,-10;10,10,10,10,10]'.*3;;
fname = 'func';
NDim = size(Bound,1);
MaxIter = 50

flag=0;
iteration = 0;

PopSize=50;     % population of members

angle=pi/4.*ones(NDim-1,PopSize);   % Initialize head angle
leftangle=angle; 
rightangle=angle;

% Bound=eval(fname);
% Defined lower bound and upper bound.
LowerBound = zeros(NDim,PopSize);
UpperBound = zeros(NDim,PopSize);
for i=1:PopSize
    LowerBound(:,i)=Bound(:,1);
    UpperBound(:,i)=Bound(:,2);
end

DResult = 1e-1;    % Desired results
population =  rand(NDim, PopSize).*(UpperBound-LowerBound) + LowerBound;     % Initialize swarm population

vmax = ones(NDim,PopSize);
for i=1:NDim
    vmax(i,:)=(UpperBound(i,:)-LowerBound(i,:));
end
r=norm(vmax(:,1));
distance=r*repmat(ones(1,PopSize),NDim,1);

a= round(((NDim+1)^.5));

for j=1:PopSize
    direction(1,j)=(cos(angle(1,j)));
    for i=2:NDim-1
        direction(i,j)=cos(angle(i,j)).*prod(sin(angle(i:NDim-1,j)));
    end
    direction(NDim,j)=prod(sin(angle(1:NDim-1,j)));
end

exexutefunction=strcat(fname,'(population,NDim)');
% Evaluate initial population
fvalue = eval(exexutefunction);

% Prevent members from flying outside search space
OutFlag = population<=LowerBound | population>=UpperBound;
population = population - OutFlag.*distance.*direction;

% Finding best member in initial population
[fbestval,index] = min(fvalue);    

bestmember=population(:,index);

oldangle=angle;
oldindex=index;
badcounter=0;

while(flag == 0) & (iteration < MaxIter)
    %rand('state',sum(100*clock))
    iteration = iteration +1;

     for j=1:PopSize
        R1=randn(1);
        R2=rand(NDim-1,1);
        R3 = rand(NDim, 1);

        if j==index % Stop and search around

            SamplePosition=[];
            SampleAngle=[];
            SampleValue=[];
            leftangle=(pi/(a^2)).*R2+angle(:,j);  %trun left, the angle range between new and old direction is \in [0,pi/a^2]
            rightangle=-(pi/(a^2)).*R2+angle(:,j); %trun right, the angle range between new and old direction is \in [0,pi/a^2]
            
            distance(:,j)=r*R1;
            
            direction(1,j)=prod(cos(angle(1:NDim-1,j)));
            for i=2:NDim-1
                direction(i,j)=sin(angle(i,j)).*prod(cos(angle(i:NDim-1,j)));
            end
            direction(NDim,j)=sin(angle(NDim-1,j));

            if badcounter>=a    % If the producer can not find a better area after $a$ iterations 
                angle(:,j)=oldangle(:,j);   %it will turn its head back to zero degree
            end

            SamplePosition = [SamplePosition,population(:,j)];
            SampleAngle = [SampleAngle,angle(:,j)];
            SampleValue = [SampleValue,fvalue(j)];
                       
            % Look Straight
            StraightPosition=population(:,j)+distance(:,j).*direction(:,j);
            
            Outflag=(StraightPosition>UpperBound(:,j) | StraightPosition<LowerBound(:,j));
            StraightPosition=StraightPosition-Outflag.*distance(:,j).*direction(:,j);
            
            Straightfunction=strcat(fname,'(StraightPosition,NDim)');
            Straightfvalue = eval(Straightfunction);
            SamplePosition = [SamplePosition,StraightPosition];
            SampleAngle = [SampleAngle,angle(:,j)];
            SampleValue = [SampleValue,Straightfvalue];

            % Look left
            direction(1,j)=prod(cos(leftangle(1:NDim-1)));
            for i=2:NDim-1
                direction(i,j)=sin(leftangle(i)).*prod(cos(leftangle(i:NDim-1)));
            end
            direction(NDim,j)=sin(leftangle(NDim-1));

            LeftPosition=population(:,j)+distance(:,j).*direction(:,j);

            Outflag=(LeftPosition>UpperBound(:,j) | LeftPosition<LowerBound(:,j));
            LeftPosition=LeftPosition-Outflag.*distance(:,j).*direction(:,j);

            Leftfunction=strcat(fname,'(LeftPosition,NDim)');
            Leftfvalue = eval(Leftfunction);
            SamplePosition = [SamplePosition,LeftPosition];
            SampleAngle = [SampleAngle,leftangle(:)];
            SampleValue = [SampleValue,Leftfvalue];

            % Look right
            direction(1,j)=prod(cos(rightangle(1:NDim-1)));
            for i=2:NDim-1
                direction(i,j)=sin(rightangle(i)).*prod(cos(rightangle(i:NDim-1)));
            end
            direction(NDim,j)=sin(rightangle(NDim-1));

            RightPosition=population(:,j)+distance(:,j).*direction(:,j);

            Outflag=(RightPosition>UpperBound(:,j) | RightPosition<LowerBound(:,j));
            RightPosition=RightPosition-Outflag.*distance(:,j).*direction(:,j);

            Rightfunction=strcat(fname,'(RightPosition,NDim)');
            Rightfvalue = eval(Rightfunction);
            SamplePosition = [SamplePosition,RightPosition];
            SampleAngle = [SampleAngle,rightangle(:)];
            SampleValue = [SampleValue,Rightfvalue];
            % sample 3 points

            [fbestdirctionval, bestdirection]=min(SampleValue);
            population(:,j)=SamplePosition(:,bestdirection);

            if bestdirection ~= 1   % if the member find a better place
                angle(:,j)=SampleAngle(:,bestdirection);
                oldangle(:,j)=angle(:,j);
                badcounter=0;
            else                    % if the member stays
                badcounter=badcounter+1;
                angle(:,j) =  (pi/(a^2)/8).*R2+angle(:,j); % Turn pi/(a^2)/2 and sample a new direction
            end


        else

            angle(1:NDim-1,j)=pi/(a^2)/2.*R2+angle(1:NDim-1,j);           

            if rand(1)>.2   % Scroungers perform scrounging 
                distance(:,j)=R3.*(bestmember-population(:,j));
                population(:,j) = population(:,j) + distance(:,j);
            else    % Rangers perform ranging 
                distance(:,j)=r*repmat(a*R1,NDim,1);
                % direction calculation
                direction(1,j)=(cos(angle(1,j)));
                for i=2:NDim-1
                    direction(i,j)=cos(angle(i,j)).*prod(sin(angle(i:NDim-1,j)));
                end
                direction(NDim,j)=prod(sin(angle(1:NDim-1,j)));
                population(:,j) = population(:,j) + distance(:,j).*direction(:,j);
            end
        end
    end

    % Prevent members from flying outside search space
    OutFlag = population<=LowerBound | population>=UpperBound;
    population = population - OutFlag.*distance.*direction;

    % Evaluate the new swarm
    fvalue = eval(exexutefunction);

    % Updating index
    [fbestval, index] = min(fvalue);

    bestmember=population(:,index);
    
    
    
    Best(iteration) =fbestval;
    
%     disp(fbestval);
end

bestmember
fbestval

plot(Best,'-');
xlabel('Iteration');
ylabel('Fvalue');
hold on;

% function f = func(x,D)      %DÎªÎ¬Êý
%     sum = 0;
%     for i = 1:D
%         sum = sum + x(i)^2;
%     end
%     f = sum;
% end
