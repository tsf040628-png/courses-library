clear;
clc;
close all;

%定义符号变量和函数
syms t;
x_analytical(t) = -2/t + 3;
dx_analytical(t) = diff(x_analytical, t);
L = @(dxt, t_val) dxt + (dxt).^2 .* t_val.^2;

%计算解析解对应的泛函值
integrand_analytical = L(dx_analytical(t), t);
J_analytical = double(int(integrand_analytical, t, 1, 2));
fprintf('根据解析解 x(t) = -2/t + 3 计算得到的泛函值:\n');
fprintf('J_analytical = %.6f\n\n', J_analytical);

%构造扰动函数并计算其泛函值
epsilon_values = -1:0.1:1;
J_perturbed_values = zeros(size(epsilon_values));
fprintf('--- 开始计算扰动函数对应的泛函值 ---\n');
fprintf('%-10s | %-15s\n', 'Epsilon', 'J_perturbed');
fprintf('----------------------------\n');

%循环计算不同 epsilon 下的 J 值
for i = 1:length(epsilon_values)
    epsilon = epsilon_values(i);
    
    %构造扰动函数 y(t) = x(t) + ε*(t-1)*(t-2)
    x_perturbed(t) = x_analytical(t) + epsilon * (t - 1) * (t - 2);
    dx_perturbed(t) = diff(x_perturbed, t);
    
    integrand_perturbed = L(dx_perturbed(t), t);
    J_perturbed_values(i) = double(int(integrand_perturbed, t, 1, 2));
    fprintf('%-10.2f | %-15.6f\n', epsilon, J_perturbed_values(i));
end

%结果可视化
figure('Name', '泛函值 J vs 扰动参数 ε', 'NumberTitle', 'off');
plot(epsilon_values, J_perturbed_values, '-o', 'LineWidth', 1.5, 'MarkerSize', 5);
hold on;
% 标记解析解的位置 (ε=0)
plot(0, J_analytical, 'r*', 'MarkerSize', 10, 'LineWidth', 2);
hold off;

title('泛函值 J 随扰动参数 \epsilon 的变化');
xlabel('扰动参数 \epsilon');
ylabel('泛函值 J');
grid on;
legend('扰动解的 J 值', '解析解的 J 值 (\epsilon = 0)');
set(gca, 'FontSize', 12);

fprintf('\n图表已生成。请观察图表，J 值在 epsilon = 0 处达到最小值。\n');

