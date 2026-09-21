function [ dist ] = vvDist( x, y )
%VTOVDIST Summary of this function goes here
%   x:NDims*n
%   y:NDims*n

dist = sqrt( sum((x-y).^2, 1)* 1/size(x,1) );