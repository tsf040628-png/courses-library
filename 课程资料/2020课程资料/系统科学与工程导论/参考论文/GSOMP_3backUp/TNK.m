function [ f] = TNK( x )
%TNK Summary of this function goes here
%   for SOB-GSOMP
% x:    NDim*popSize
Bound=[0 pi];

if nargin==0
    f = Bound;
else
    f1 = x(1,:);
    f2 = x(2,:);
    f = [f1; f2];
end