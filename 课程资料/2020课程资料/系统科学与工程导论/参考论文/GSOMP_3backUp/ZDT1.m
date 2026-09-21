function [ f1, f2 ] = ZDT1( x )
%ZDT1 Summary of this function goes here
%   for GSOMP
Bound=[0 1];

if nargin==0
    f1 = Bound;
    f2 = Bound;
else
    n = size(x,1);
    g = 1 + 9 * sum( x(2:n,:), 1) / (n - 1);
    f1 = x(1,:);
    f2 = g .* (1 - sqrt(x(1,:)./g));
end


