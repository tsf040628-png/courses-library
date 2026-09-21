function f = evaluate_objective(x,problem)

% Function to evaluate the objective functions for the given input vector
% x. x has the decision variables

switch problem
    case 1
        f = [];
%         % Objective function one
%         f(1) = 1 - exp(-4*x(1))*(sin(6*pi*x(1)))^6;
%         sum = 0;
%         for i = 2 : 6
%             sum = sum + x(i)/4;
%         end
%           rp=[48.8261  21.5126  22.1414  12.2482  12.0529];
%           x = [rp x];
           objfitness=function1(x);
           f(1)= objfitness(1);
           f(2)= objfitness(2);


        %% Intermediate function
%         g_x = 1 + 9*(sum)^(0.25);
        %% Objective function one


    case 2
        f = [];
        %% Intermediate function
%         g_x = 0;
%         for i = 3 : 12
%             g_x = g_x + (x(i) - 0.5)^2;
%         end
%         %% Objective function one
%         f(1) = (1 + g_x)*cos(0.5*pi*x(1))*cos(0.5*pi*x(2));
%         %% Objective function two
%         f(2) = (1 + g_x)*cos(0.5*pi*x(1))*sin(0.5*pi*x(2));       
%         %% Objective function three
%         f(3) = (1 + g_x)*sin(0.5*pi*x(1));
          ll=x';
          f(1)=CalFitnessnew('case30test',ll,1);
          f(2)=CalFitnessnew('case30test',ll,2);
          f(3)=CalFitnessnew('case30test',ll,3);

end
