function [ f1, f2 ] = FON( x )
%FON Summary of this function goes here
%   for GSOMP
Bound=[-4 4];

if nargin==0
    f1 = Bound;
    f2 = Bound;
else
    f1 = 1 - exp( -sum( (x - 1/sqrt(3)).^2, 1));   %f1
    f2 = 1 - exp( -sum( (x + 1/sqrt(3)).^2, 1));   %f2
end
