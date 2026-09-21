function [ f ] = DEB( x )
%DEB Summary of this function goes here
%   for MOGD-GSOMP
% x:    NDim*popSize
Bound=[0.1 1;
       0 5];

if nargin==0
    f = Bound;
else
    f1 = x(1,:);   %f1
    f2 = (1+x(2,:))./x(1,:);   %f2
    f = [f1; f2];
end