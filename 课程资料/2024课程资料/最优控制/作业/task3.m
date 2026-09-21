b=0;
a=1;
% 系统参数
A = [0 1; 0 0]; % 状态矩阵
B = [0; 1];       % 输入矩阵
Q = [1 b; b a];   % 状态权重矩阵
R = 1;            % 控制权重矩阵

% 求解Riccati方程
[P, ~, ~] = care(A, B, Q, R);

% 最优控制律
K = R^(-1) * B' * P; % 控制增益矩阵

% 计算闭环系统的特征值
A_cl = A - B*K; % 闭环系统矩阵
eig_A_cl = eig(A_cl); % 闭环系统特征值

% 显
disp('Riccati矩阵P:');
disp(P);
disp('最优控制增益K:');
disp(K);
disp('闭环系统特征值:');
disp(eig_A_cl);

% 仿真设置
tspan = [0 10]; % 时间范围
x0 = [1; 0]; % 初始状态

% 使用ode45进行仿真
[t, x] = ode45(@(t, x) A_cl*x, tspan, x0);

% 绘制结果
figure;
plot(t, x);
xlabel('时间 (s)');
ylabel('状态变量');
title('系统状态响应');
grid on;
