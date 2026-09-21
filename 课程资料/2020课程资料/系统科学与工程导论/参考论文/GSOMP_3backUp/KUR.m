function [ f1, f2 ] = KUR( x )
%KUR Summary of this function goes here
%   Detailed explanation goes here
Bound=[-5 5];

if nargin==0
    f1 = Bound;
    f2 = Bound;
else
    n = size(x,1);
    f1 = sum( -10*exp( -0.2*sqrt( x(1:n-1,:).^2+x(2:n,:).^2 ) ), 1);
    f2 = sum( abs(x).^0.8 + 5*sin(x.^3), 1);
end