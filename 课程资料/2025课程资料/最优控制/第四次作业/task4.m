% 系统参数
A = [0 1; 0 0]; % 状态矩阵
B = [0; 1];       % 输入矩阵
Q = [2 1; 1 4];   % 状态权重矩阵
R = 0.5;            % 控制权重矩阵
tf = 20; % 终端时间（s）
F = [1 0; 0 2]; % 已知的 P(tf)

% ========== 有限时域黎卡提方程（DRE）求解 ==========
n = size(A,1);
Rinv = 1 / R;

% DRE: dP/dt = -A'*P - P*A + P*B*R^{-1}*B'*P - Q
dre_ode = @(t, Pvec) ...
    reshape( -A'*reshape(Pvec,n,n) - reshape(Pvec,n,n)*A + ...
             reshape(Pvec,n,n)*B*Rinv*B'*reshape(Pvec,n,n) - Q, n*n, 1 );

Pvec_tf = F(:);
% 从 tf 反向积分到 0
[tP_rev, Pvec_sol_rev] = ode45(dre_ode, [tf 0], Pvec_tf);

% 翻转为升序时间 tP (从 0 到 tf)
tP = flipud(tP_rev);
Pvec_sol = flipud(Pvec_sol_rev);

% 计算 K(t) = R^{-1} * B' * P(t) （每行为 1x2）
numT = size(Pvec_sol,1);
Ksol = zeros(numT, n);
for i = 1:numT
    Pi = reshape(Pvec_sol(i,:)', n, n);
    Ksol(i,:) = (Rinv * B' * Pi); % 1 x n
end

% 显示 t=0 时的 P 和 K
P0 = reshape(Pvec_sol(1,:)', n, n);
K0 = Ksol(1,:);
disp('P(0) =');
disp(P0);
disp('K(0) =');
disp(K0);

% ========== 使用时变增益 K(t) 做闭环仿真 ==========
t_end = 20;        % 仿真结束时间
tspan_sim = [0 t_end];
x0 = [1; 0];

% 插值 K(t)
K_interp = @(t) interp1(tP, Ksol, t, 'linear', 'extrap'); 

% 时变闭环动力学：dx/dt = (A - B*K(t)) * x
dxdt = @(t, x) (A - B * K_interp(t)) * x;

[t_sim, x_sim] = ode45(dxdt, tspan_sim, x0);

% 计算控制输入 u(t) = -K(t) * x(t)
K_mat_sim = interp1(tP, Ksol, t_sim, 'linear', 'extrap'); % Nx2
u_sim = -sum(K_mat_sim .* x_sim, 2);

% 绘图：状态和控制
figure;
plot(t_sim, x_sim, 'LineWidth', 1.2);
xlabel('时间 (s)');
ylabel('状态');
title('时变最优控制下系统状态响应');
grid on;
legend('x_1', 'x_2');

figure;
plot(t_sim, u_sim, 'r', 'LineWidth', 1.2);
xlabel('时间 (s)');
ylabel('控制 u(t)');
title('控制输入 u(t)');
grid on;

