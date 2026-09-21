function f = initialize_variables(N,problem)

% function f = initialize_variables(N,problem)
% N - Population size
% problem - takes integer values 1 and 2 where,
%           '1' for MOP1
%           '2' for MOP2
%
% This function initializes the population with N individuals and each
% individual having M decision variables based on the selected problem. 
% M = 6 for problem MOP1 and M = 12 for problem MOP2. The objective space
% for MOP1 is 2 dimensional while for MOP2 is 3 dimensional.

%
%  Copyright (c) 2009, Aravind Seshadri
%  All rights reserved.
%
%  Redistribution and use in source and binary forms, with or without 
%  modification, are permitted provided that the following conditions are 
%  met:
%
%     * Redistributions of source code must retain the above copyright 
%       notice, this list of conditions and the following disclaimer.
%     * Redistributions in binary form must reproduce the above copyright 
%       notice, this list of conditions and the following disclaimer in 
%       the documentation and/or other materials provided with the distribution
%      
% Both the MOP's has 0 to 1 as its range for all the decision variables. 
switch problem
    case 1
        M = 24;
        K = 26;
    case 2
        M = 24;
        K = 27;
end
fname = @function1;
Bound = fname();
% Defined lower bound and upper bound.
LowerBound = zeros(M,N);
UpperBound = zeros(M,N);
for i=1:N
    LowerBound(:,i) = Bound(:,1);
    UpperBound(:,i) = Bound(:,2);
end


population = rand(M, N).*(UpperBound-LowerBound) + LowerBound;
p=population';

% Initialize GSO population

for i = 1 : N
    % Initialize the decision variables
    for j = 1 : M
%         f(i,j) = rand(1); % i.e f(i,j) = min + (max - min)*rand(1);
          f(i,j) = p(i,j);
    end

    % Evaluate the objective function
    f(i,M + 1: K) = evaluate_objective(f(i,:),problem);
end
f;


