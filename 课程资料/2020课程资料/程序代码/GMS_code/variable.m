%% variable
clear;clc;
%% Determine the scale of the problem
%% case1
% Case='case1';
% data=Data(Case);

%% case2
% Case='case2';
% data=Data(Case);

%% custom case   N_{t} Number of time period. 
% the number of Generators of producer1: NG1, same as NG2,NG3
% Nt<=52, NG1<=14, NG2<=10, NG3<=8, 
Case='custom case';
Nt=15; NG1=3; NG2=3; NG3=3;
data=Data(Case,Nt,NG1,NG2,NG3);

%% determine size 
Nt=size(data.DPL,1);
NG1=size(data.G_par_P1,1);
NG2=size(data.G_par_P2,1);
NG3=size(data.G_par_P3,1);

% Maintenance variable
var.





















