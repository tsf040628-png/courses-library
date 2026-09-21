function [vector_w,membership,Choose_member_index,Choose_membership] = BalancedDecisionmaker(data)
[Sizex,~] = size(data);

%% 计算得到f_parameter,为A阵
%此处直接使用max和min也是逐列取max/min值
max_population = max(data);
min_population = min(data);
f_parameter = repmat(max_population,Sizex,1)-data;
f_parameter = f_parameter./repmat(max_population-min_population,Sizex,1);
f_parameter = f_parameter(:,1:end-1);

%% 准备好MATLAB线性规划的标准输入
%第一个约束：所有x大于0
A = -eye(6);
zero_parameter = zeros(Sizex,1);
ones_parameter = ones(Sizex,1);
%第二个约束,放缩max(-N)的结果
A_min = [zero_parameter,ones_parameter,-f_parameter];
A_max = [-ones_parameter,zero_parameter,f_parameter];
A = [A;A_min;A_max];
b = zeros(Sizex*2+6,1);
Aeq = [0,0,1,1,1,1];
beq = 1;
options = optimset('LargeScale','off','Diagnostics','on','MaxIter',1000);
[x,fval,exitflag,output,lambda] = linprog([1,-1,0,0,0,0],A,b,Aeq,beq,[0;0;1e-2;1e-2;1e-2;1e-2],[1;1;1;1;1;1],options)

vector_w = x(3:7);
Choose_membership = x(1:2);
membership = data*vector_w;
[~,Choose_member_index(1)] = max(membership);
[~,Choose_member_index(2)] = min(membership);
end

