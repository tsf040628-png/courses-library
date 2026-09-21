%重新对个体进行评价
addpath('15_DataSaving');
addpath('case_data');
max_iter = 100;

global numberofsample windenvironment possibility bus

numberofsample = 20;
load('wind_data');
windenvironment=Wind_P';
possibility=Posibility;
[~, bus, ~, ~, ~, ~] = feval('case30test');

archive = [];
ind = [];
hv_value = zeros(1,max_iter);
test_bound = [10.0,1.0,1.0,1.0,80.0];
for i = 1:max_iter
    Value_name = strcat("GSOMP_population_",int2str(i),".mat");
    temps = load(Value_name);
    temp_individual = temps.population;
    %计算出结果
    [f_1,f_2,f_3,f_4,f_5] = function2(temp_individual);
    temp_ = [f_1',f_2',f_3',f_4',f_5'];
    if i == 1
        archive = temp_;
        ind = temp_individual';
    else
        archive = [archive;temp_];
        ind = [ind;temp_individual'];
    end
    %帕累托排序
    ispareto = paretofront(temp_);
    archive(ispareto == 0,:) = [];
    ind(ispareto == 0,:) = [];
    
    hv_value(i) = mexPPPA(archive,test_bound,10000,6);
end

figure(1)
plot(hv_value);