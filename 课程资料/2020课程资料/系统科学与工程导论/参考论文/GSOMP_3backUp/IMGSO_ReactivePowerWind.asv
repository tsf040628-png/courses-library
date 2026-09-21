clear;
pop = 30;
gen = 200;
pro = 1;
run('C:\MGSO_ReactiveWind_latest\case30test.m');
global bus;
global numberofsample;
numberofsample=15;
global  windenvironment;   % wind environment in each generartion for MOGSO
windenvironment=zeros(numberofsample,5);
fname = @function1;  
NDim = 24-5;      % dimension  
switch pro
    case 1
        % M is the number of objectives.
        M = 2;
        % V is the number of decision variables. In this case it is
        % difficult to visualize the decision variables space while the
        % objective space is just two dimensional.
        V = 24-5;
    case 2
        M = 3;
        V = 24-5;
end

% Initialize the population
chromosome = initialize_variables(pop,pro);
[producer1,index1]=min(chromosome(:,V+1));
bestmember1=chromosome(index1,1:V);
[producer2,index2]=min(chromosome(:,V+2));
bestmember2=chromosome(index2,1:V);


%% Sort the initialized population
% Sort the population using non-domination-sort. This returns two columns
% for each individual which are the rank and the crowding distance
% corresponding to their position in the front they belong. 
chromosome = non_domination_sort_mod(chromosome,pro);
% 更新Producer
PopSize=pop;
NDim=V;
initial_angle = pi/4.*ones(NDim-1,PopSize);
angle = initial_angle;
leftangle = angle;
rightangle = angle;

Bound = fname();
% Defined lower bound and upper bound.
LowerBound = zeros(NDim,PopSize);
UpperBound = zeros(NDim,PopSize);
for i=1:PopSize
    LowerBound(:,i) = Bound(:,1);
    UpperBound(:,i) = Bound(:,2);
end

population=chromosome(:,1:V)';  % Initialize GSO population
vmax = ones(NDim,PopSize);
for i = 1:NDim
    vmax(i,:) = (UpperBound(i,:)-LowerBound(i,:));
end
l_max=norm(vmax(:,1));
distance = l_max.*ones(NDim,1);
% distance = l_max.*repmat(ones(1,PopSize),NDim,1);
distance = repmat(distance,1,PopSize);% Constant a
a = round(((NDim+1)^.5));

max_pursuit_angle = (pi/(a^2));
max_turning_angle = max_pursuit_angle/2;

% Calculate initial directions from initial angles
for j = 1:PopSize
    direction(1,j) = (cos(angle(1,j)));
    for i=2:NDim-1
        direction(i,j) = cos(angle(i,j)).*prod(sin(angle(i:NDim-1,j)));
    end
    direction(NDim,j) = prod(sin(angle(1:NDim-1,j)));
end
for i = 1:PopSize,
    fvalue(i) =chromosome(i,V+1); 
    gvalue(i) =chromosome(i,V+2); 
end

% Prevent memeber from flying outside search space
% OutFlag = population<=LowerBound | population>=UpperBound;
% population = population - OutFlag.*distance.*direction;

% Finding best memeber in initial population

[fbestval,index] = min(fvalue);
[gbestval,index1] = min(gvalue);

% Find the globe best
bestmember = population(:,index);
bestmember1 = population(:,index1);

oldangle = angle;
oldindex = index;
badcounter = 0;
fuzy=0.5;

%% Start the evolution process

% The following are performed in each generation
% Select the parents
% Perfrom crossover and Mutation operator
% Perform Selection
% 

for i = 0 :gen
    i = i+1;
    if i==1
       R3= rand(NDim, 1);
       ran(iteration)=0.2;
    else
         if  fuzy<0.2
           R3=0.8+0.2*rand(NDim, 1);
           ran(iteration)=1/(2.8571+2.5357*sin(fuzy));
         else
            R3= 0.8*rand(NDim, 1);
            ran(iteration)=0.2;
         end
    end


  for j = 1:PopSize
         
        if j == index 
        % Best member at as producer, it stops and searches.
            R1 = randn(1);
            R2 = rand(NDim-1,1);
%            R3 = rand(NDim, 1);

            distance(:,j)=l_max*R1;
            
            SamplePosition = [];
            SampleAngle = [];
            SampleValue = [];
            SampleDirection = [];
          
            % If the producer cannot find a better area after $a$ iterations,
            % it will turn its head back to zero degree
            if badcounter>=a
                angle(:,j)=oldangle(:,j);
            end

            % Save current fitness value to SamplePosition
            SamplePosition = [SamplePosition,population(:,j)];
            SampleAngle = [SampleAngle,angle(:,j)];
            SampleValue = [SampleValue,fvalue(j)];
            SampleDirection = [SampleDirection, direction(:,j)];
            
            % Look Straight
            direction(1,j)=prod(cos(angle(1:NDim-1,j)));
            for i=2:NDim-1
                direction(i,j)=sin(angle(i,j)).*prod(cos(angle(i:NDim-1,j)));
            end
            direction(NDim,j)=sin(angle(NDim-1,j));
            StraightPosition=population(:,j)+distance(:,j).*direction(:,j);   
            Outflag=(StraightPosition>UpperBound(:,j) | StraightPosition<LowerBound(:,j));
            StraightPosition=StraightPosition-Outflag.*distance(:,j).*direction(:,j);
%             Outflag=(StraightPosition>UpperBound(:,j) |StraightPosition<LowerBound(:,j));
%             while(Outflag~=0)
%                 m1=rand(1);
%                 StraightPosition=StraightPosition-m1*Outflag.*distance(:,j).*direction(:,j);
%                 Outflag=(StraightPosition>UpperBound(:,j) ||StraightPosition<LowerBound(:,j));
%             end

            Straightfvalue = function2(StraightPosition');
            Straightfvalue=Straightfvalue(1);
%           Straightfvalue = CalFitnessnew('case30test',StraightPosition1,1);
            SamplePosition = [SamplePosition,StraightPosition];
            SampleAngle = [SampleAngle,angle(:,j)];
            SampleValue = [SampleValue,Straightfvalue];
            SampleDirection = [SampleDirection, direction(:,j)];

            % Look left
            leftangle = angle(:,j) + max_pursuit_angle.*R2/2;  %look left
            direction(1,j)=prod(cos(leftangle(1:NDim-1)));
            for i=2:NDim-1
                direction(i,j)=sin(leftangle(i)).*prod(cos(leftangle(i:NDim-1)));
            end
            direction(NDim,j)=sin(leftangle(NDim-1));  
            
            LeftPosition=population(:,j)+distance(:,j).*direction(:,j); 
            Outflag=(LeftPosition>UpperBound(:,j) | LeftPosition<LowerBound(:,j));
            LeftPosition=LeftPosition-Outflag.*distance(:,j).*direction(:,j);
%             Outflag=(LeftPosition>UpperBound(:,j) | LeftPosition<LowerBound(:,j));
% 
%             while(Outflag==1)
%             LeftPosition=LeftPosition-rand(1)*Outflag.*distance(:,j).*direction(:,j);
%             Outflag=(LeftPosition>UpperBound(:,j) | LeftPosition<LowerBound(:,j));
%             end
            Leftfvalue = function2(LeftPosition');
            Leftfvalue=Leftfvalue(1);
%           Leftfvalue = CalFitnessnew('case30test',LeftPosition1,1);
            % Save the value to a vector SamplePosition
%            Leftfvalue =CalFitnessnew('case30test',LeftPosition,1);
            SamplePosition = [SamplePosition,LeftPosition];
            SampleAngle = [SampleAngle,leftangle(:)];
            SampleValue = [SampleValue,Leftfvalue];
            SampleDirection = [SampleDirection, direction(:,j)];

            % Look right
            rightangle = angle(:,j) - max_pursuit_angle.*R2/2; %look right 
            direction(1,j)=prod(cos(rightangle(1:NDim-1)));
            for i=2:NDim-1
                direction(i,j)=sin(rightangle(i)).*prod(cos(rightangle(i:NDim-1)));
            end
            direction(NDim,j)=sin(rightangle(NDim-1));   
            
            RightPosition=population(:,j)+distance(:,j).*direction(:,j);
            Outflag=(RightPosition>UpperBound(:,j) | RightPosition<LowerBound(:,j));

            RightPosition=RightPosition-Outflag.*distance(:,j).*direction(:,j);
%             Outflag=(RightPosition>UpperBound(:,j) | RightPosition<LowerBound(:,j));
            % Save the value to a vector SamplePosition
          
            
%             while(Outflag==1)
%             RightPosition=RightPosition-rand(1)*Outflag.*distance(:,j).*direction(:,j);
%             Outflag=(RightPosition>UpperBound(:,j) | RightPosition<LowerBound(:,j));
%             end

            Rightfvalue = function2(RightPosition');
            Rightfvalue = Rightfvalue(1);
%            Rightfvalue = CalFitnessnew('case30test',RightPosition1,1);
            SamplePosition = [SamplePosition,RightPosition];
            SampleAngle = [SampleAngle,rightangle(:)];
            SampleValue = [SampleValue,Rightfvalue];
            SampleDirection = [SampleDirection, direction(:,j)];
            
            % sample 4 points and fly/stay to/at the best position
            [fbestdirctionval, best_position_ID] = min(SampleValue);
            population1 = SamplePosition(:,best_position_ID);
            population=[population,population1]; 


            if best_position_ID ~= 1   % if the producer finds a better place (1 means current position)
                angle(:,j) = SampleAngle(:,best_position_ID);
                oldangle(:,j) = angle(:,j);
                badcounter = 0;
            else                    % if the producer stays
                badcounter = badcounter+1;
                angle(:,j) =  angle(:,j) + max_turning_angle.*R2; % Turn and sample a new direction
            end
            
        else if j == index1 
            
%             ||index1
%             
%             % Best member at as producer, it stops and searches.
           R1 = randn(1);
           R2 = rand(NDim-1,1);
           R3 = rand(NDim, 1);

            distance(:,j)=l_max*R1;
            
            SamplePosition = [];
            SampleAngle = [];
            SampleValue = [];
            SampleDirection = [];
          
            % If the producer cannot find a better area after $a$ iterations,
            % it will turn its head back to zero degree
            if badcounter>=a
                angle(:,j)=oldangle(:,j);
            end

            % Save current fitness value to SamplePosition
            SamplePosition = [SamplePosition,population(:,j)];
            SampleAngle = [SampleAngle,angle(:,j)];
            SampleValue = [SampleValue,fvalue(j)];
            SampleDirection = [SampleDirection, direction(:,j)];
            
            % Look Straight
            direction(1,j)=prod(cos(angle(1:NDim-1,j)));
            for i=2:NDim-1
                direction(i,j)=sin(angle(i,j)).*prod(cos(angle(i:NDim-1,j)));
            end
            direction(NDim,j)=sin(angle(NDim-1,j));
            
            StraightPosition=population(:,j)+distance(:,j).*direction(:,j);   
            Outflag=(StraightPosition>UpperBound(:,j) | StraightPosition<LowerBound(:,j));
            StraightPosition=StraightPosition-Outflag.*distance(:,j).*direction(:,j);
%             Outflag=(StraightPosition>UpperBound(:,j) |StraightPosition<LowerBound(:,j));
%             while(Outflag~=0)
%                 m1=rand(1);
%                 StraightPosition=StraightPosition-m1*Outflag.*distance(:,j).*direction(:,j);
%                 Outflag=(StraightPosition>UpperBound(:,j) ||StraightPosition<LowerBound(:,j));
%             end
            Straightfvalue = function2(StraightPosition');
            Straightfvalue=Straightfvalue(2);

            SamplePosition = [SamplePosition,StraightPosition];
            SampleAngle = [SampleAngle,angle(:,j)];
            SampleValue = [SampleValue,Straightfvalue];
            SampleDirection = [SampleDirection, direction(:,j)];

            % Look left
            leftangle = angle(:,j) + max_pursuit_angle.*R2/2;  %look left
            direction(1,j)=prod(cos(leftangle(1:NDim-1)));
            for i=2:NDim-1
                direction(i,j)=sin(leftangle(i)).*prod(cos(leftangle(i:NDim-1)));
            end
            direction(NDim,j)=sin(leftangle(NDim-1));  
            
            LeftPosition=population(:,j)+distance(:,j).*direction(:,j); 
            Outflag=(LeftPosition>UpperBound(:,j) | LeftPosition<LowerBound(:,j));
            LeftPosition=LeftPosition-Outflag.*distance(:,j).*direction(:,j);
%             Outflag=(LeftPosition>UpperBound(:,j) | LeftPosition<LowerBound(:,j));
% 
%             while(Outflag==1)
%             LeftPosition=LeftPosition-rand(1)*Outflag.*distance(:,j).*direction(:,j);
%             Outflag=(LeftPosition>UpperBound(:,j) | LeftPosition<LowerBound(:,j));
%             end

              Leftfvalue = function2(LeftPosition');
              Leftfvalue=Leftfvalue(2);

            % Save the value to a vector SamplePosition

            SamplePosition = [SamplePosition,LeftPosition];
            SampleAngle = [SampleAngle,leftangle(:)];
            SampleValue = [SampleValue,Leftfvalue];
            SampleDirection = [SampleDirection, direction(:,j)];

            % Look right
            rightangle = angle(:,j) - max_pursuit_angle.*R2/2; %look right 
            direction(1,j)=prod(cos(rightangle(1:NDim-1)));
            for i=2:NDim-1
                direction(i,j)=sin(rightangle(i)).*prod(cos(rightangle(i:NDim-1)));
            end
            direction(NDim,j)=sin(rightangle(NDim-1));   
            
            RightPosition=population(:,j)+distance(:,j).*direction(:,j);
            Outflag=(RightPosition>UpperBound(:,j) | RightPosition<LowerBound(:,j));

            RightPosition=RightPosition-Outflag.*distance(:,j).*direction(:,j);
%             Outflag=(RightPosition>UpperBound(:,j) | RightPosition<LowerBound(:,j));
            % Save the value to a vector SamplePosition
          
            
%             while(Outflag==1)
%             RightPosition=RightPosition-rand(1)*Outflag.*distance(:,j).*direction(:,j);
%             Outflag=(RightPosition>UpperBound(:,j) | RightPosition<LowerBound(:,j));
%             end
              Rightfvalue = function2(RightPosition');
              Rightfvalue = Rightfvalue(2);

            SamplePosition = [SamplePosition,RightPosition];
            SampleAngle = [SampleAngle,rightangle(:)];
            SampleValue = [SampleValue,Rightfvalue];
            SampleDirection = [SampleDirection, direction(:,j)];
            
            % sample 4 points and fly/stay to/at the best position

            [fbestdirctionval, best_position_ID] = min(SampleValue);
%             population(:,j) = SamplePosition(:,gest_position_ID);
            population=[population,SamplePosition(:,best_position_ID)]; 

            if best_position_ID ~= 1   % if the producer finds a better place (1 means current position)
                angle(:,j) = SampleAngle(:,best_position_ID);
                oldangle(:,j) = angle(:,j);
                badcounter = 0;
            else                    % if the producer stays
                badcounter = badcounter+1;
                angle(:,j) =  angle(:,j) + max_turning_angle.*R2; % Turn and sample a new direction
            end
            
        else
            R2 = rand(NDim-1,1);
            angle(1:NDim-1,j) = angle(1:NDim-1,j) + max_turning_angle.*R2;           

            if rand(1)>ran(iteration)                                                                          % 主要通过跟随者和逃逸者复制种群！和NSGA-II类似！
                % Scroungers' behaviour
                 distance(:,j) =R3.*(bestmember-population(:,j));
                 population(:,j) = population(:,j) + distance(:,j);
 
                
                population1=population(:,j)+1*rand(1)*(population(:,index)-population(:,j))
                                  +1*rand(1)*(population(:,index1)-population(:,j));
                population=[population,population1]; 
                             
                
                
            else
                % Rangers' behaviour             
               distance(:,j)=l_max.*repmat(a*R1,NDim,1);
                % direction calculation
                direction(1,j)=(cos(angle(1,j)));
                for i=2:NDim-1
                    direction(i,j)=cos(angle(i,j)).*prod(sin(angle(i:NDim-1,j)));
                end
                direction(NDim,j)=prod(sin(angle(1:NDim-1,j)));
                population1= population(:,j) + distance(:,j).*direction(:,j);
                population=[population,population1]; 
            end
            end
        end
  end
     population
     OutFlag = (population<=[LowerBound,LowerBound]| population>=[UpperBound,UpperBound]);
     population = population - OutFlag.*[distance,distance].*[direction,direction];
     population(population>[UpperBound,UpperBound])=UpperBound(population>[UpperBound,UpperBound]);                % crop to upper range
     population(population<[LowerBound,LowerBound])=LowerBound(population<[LowerBound,LowerBound]);                 % crop to lower range   
     chromosome=population';
     
    for i=1:2*pop

      chrom=[chromosome(i,:)]; 
%     chromosome(i,20) = CalFitnessnew('case30test', chrom', 1);
%     chromosome(i,21) = CalFitnessnew('case30test', chrom', 2);
      fitnes=function2(chrom); 

      chromosome(i,20) = fitnes(1);
      chromosome(i,21) = fitnes(2);
    end
    chromosome;

chromosome =non_domination_sort_mod(chromosome,pro);
chromosome = replace_chromosome(chromosome,pro,pop);
population=chromosome(:,1:V)';

for i = 1:PopSize,
    fvalue(i) =chromosome(i,V+1); 
    gvalue(i) =chromosome(i,V+2); 
end

% Prevent memeber from flying outside search space
% OutFlag = population<=LowerBound | population>=UpperBound;
% population = population - OutFlag.*distance.*direction;

% Finding best memeber in initial population

[fbestval,index] = min(fvalue);
[gbestval,index1] = min(gvalue);


    if ~mod(i,10)
        fprintf('%d\n',i);
    end
    end
% % Result
% % Save the result in ASCII text format.
save solution.txt chromosome -ASCII;

% % Visualize
% The following is used to visualize the result for the given problem.
switch pro
    case 1
        plot(chromosome(:,V + 1),chromosome(:,V + 2),'*');
        title('MOP1 using NSGA-II');
        xlabel('f(x_1)');
        ylabel('f(x_2)');

    case 2
        plot3(chromosome(:,V + 1),chromosome(:,V + 2),chromosome(:,V + 3),'*');
        title('MOP2 using NSGA-II');
        xlabel('f(x_1)');
        ylabel('f(x_2)');
        zlabel('f(x_3)');

end   
hold on;

