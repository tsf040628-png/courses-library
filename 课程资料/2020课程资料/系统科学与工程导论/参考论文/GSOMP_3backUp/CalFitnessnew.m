function [cur,Slim_max,voltage_margin,voltage_stability,Economic_risk]=CalFitnessnew(casename,x,numofscens)
%global bus;
%global windenvironment;
% [Fitness,SumVoltageDeviations,Vlim,Qglim]=CalFitnessnew(casename,x)
%
%   Run power flow with a set of control varibles.
%
% Input Arguments:
%   casename       - the name of the evaluation .m function
%   x      - a set of control varibles from algorithms

% Modified power flow program for Matlab
% Copyright (C) 2003 Shan He, the University of Liverpool
% Intelligence Engineering & Automation Group


%% define named indices into bus, gen, branch matrices
[PQ, PV, REF, NONE, BUS_I, BUS_TYPE, PD, QD, GS, BS, BUS_AREA, VM, ...
    VA, BASE_KV, ZONE, VMAX, VMIN, LAM_P, LAM_Q, MU_VMAX, MU_VMIN] = idx_bus;
[GEN_BUS, PG, QG, QMAX, QMIN, VG, MBASE, ...
    GEN_STATUS, PMAX, PMIN, MU_PMAX, MU_PMIN, MU_QMAX, MU_QMIN] = idx_gen;
[F_BUS, T_BUS, BR_R, ~, BR_B, RATE_A, RATE_B, ...
    RATE_C, TAP, SHIFT, BR_STATUS, PF, QF, PT, QT, MU_SF, MU_ST] = idx_brch;


lambda1=100*510;
lambda2=0.01*100;
windpositions=[2 7 10 16 24];

%弃风量细化方法：先进行的弃风量很少：1/1000；随着迭代的增加弃风量变多
%cur_parameter = 0.02;
cur_parameter = 0.125;
global bus;

%移植测试用代码，记得删掉，上面全局变量回复
load('wind_data');
windenvironment=Wind_P';

if nargin==1
    [baseMVA, ~, gen, branch, area, gencost] = feval(casename);
    xfmr = find(branch(:, TAP));
    genbus = [find(bus(:,BUS_TYPE)==3); find(bus(:,BUS_TYPE)==2)];
    QcIndices = find(bus(:,BS));
    
    Bound=[gen(2:size(gen,1),PMIN) gen(2:size(gen,1),PMAX); bus(genbus,VMIN) bus(genbus,VMAX); ...
        1*ones(size(xfmr,1),1) 17*ones(size(xfmr,1),1); 0*ones(size(QcIndices,1),1) 6*ones(size(QcIndices,1),1)];
else
    %计算潮流
    [Fuelcost,valve_value,Emission,TaxCO2,Totalloss,Lmax, TotalPg,SumVoltageDeviations,Vlim,Qglim,Slim,BusV,gen,isConverge] = calpfnew(casename,x);
    cur = 0;
    %未收敛的处理方法
    counts=0;
    while(~isConverge)
        counts=counts+1;
        bus(windpositions,3) = bus(windpositions,3) + windenvironment(numofscens,:)'*cur_parameter;
        cur = cur + windenvironment(numofscens,:)'*cur_parameter;
        [Fuelcost,valve_value,Emission,TaxCO2,Totalloss,Lmax, TotalPg,SumVoltageDeviations,Vlim,Qglim,Slim,BusV,gen,isConverge] = calpfnew(casename,x);
        if(any(counts>=8))
            %fprintf("flow not Converged!\n");
            break;
        end
        %开始另一轮，cur__parameter就要改变
        %cur_parameter = cur_parameter + 0.001;

    end
    if(counts ~= 0)%进行了弃风
        %改正回来
        bus(windpositions,3) = bus(windpositions,3) - cur;
    end
    %计算弃风量（上式）
    cur = sum(cur);
    %计算最大超载率--线路裕度(因为值是反着来的)
    Slim_max=max(Slim);
    %计算电压裕度
    voltage_margin = sum(Vlim);
    %计算静态电压稳定裕度
    voltage_stability = Lmax;
    %计算经济性风险（此处按照Fuelcost的罚函数统计出cost，在计算function的时候进行风险计算）
    %---目前改为发电成本 11.29
    Economic_risk = Fuelcost; %+ 1*lambda1*sum(Vlim)+1*lambda2*sum(Qglim);
    
    
end
