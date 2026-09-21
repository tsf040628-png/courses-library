clc; clear;

% ===== 定义问题 =====
% f(x) = 4x1^2 - 3x1x2 + 5x2^2 + 3x1 - 10x2
% 等价于 0.5*x'Hx + c'x
H = [8, -3; -3, 10];   % Hessian矩阵（2阶二次项系数乘2）
c = [3; -10];           % 一次项系数
A = [1, 2];             % 约束矩阵
b = 0;                  % 约束常数

% ===== 调用通用KKT函数 =====
[x_opt, lambda_opt] = kkt_solve(H, c, A, b);

% ===== 输出结果 =====
disp('最优解 x* = ');
disp(x_opt);
disp('最优拉格朗日乘子 λ* = ');
disp(lambda_opt);

% ===== 验证目标函数值 =====
f_opt = 4*x_opt(1)^2 - 3*x_opt(1)*x_opt(2) + 5*x_opt(2)^2 + 3*x_opt(1) - 10*x_opt(2);
disp(['最优目标函数值 f* = ', num2str(f_opt)]);
function [x_opt, lambda_opt] = kkt_solve(H, c, A, b)
% 通用KKT求解器，用于带等式约束的二次优化问题
% min (1/2)x'Hx + c'x
% s.t. A x = b
%
% 输入：
%   H: Hessian矩阵 (n×n)
%   c: 一次项向量 (n×1)
%   A: 约束矩阵 (m×n)
%   b: 约束常数向量 (m×1)
%
% 输出：
%   x_opt: 最优解
%   lambda_opt: 对应的拉格朗日乘子

    % 构建KKT矩阵
    KKT = [H, A'; A, zeros(size(A,1))];
    
    % 右端向量
    rhs = [-c; b];
    
    % 求解
    sol = KKT \ rhs;
    
    % 提取结果
    x_opt = sol(1:size(H,1));
    lambda_opt = sol(size(H,1)+1:end);
end
