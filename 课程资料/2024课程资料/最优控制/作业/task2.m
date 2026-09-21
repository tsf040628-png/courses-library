% 定义符号变量
syms x a b

% 假设 y(x) = x^2/2 + ax + b
y = x^2/2 + a*x + b;

% 计算 y' 和 y''
y_prime = diff(y, x);   % y'
y_double_prime = diff(y_prime, x);  % y''

% 设定泛函中的 Lagrange 函数
L = 0.5*y_prime^2 + y*y_prime + y_prime + y;

% 对 y' 进行手动求导，L对y'的偏导数
L_y_prime = y_prime+y+1;

% 对 y 进行手动求导，L对y的偏导数
L_y =y_prime+1;


% 处理横截条件，求解 a 和 b
eqn1 = subs(L_y_prime, x, 0) == 0;  
eqn2 = subs(L_y_prime, x, 2) == 0;  

% 求解 a 和 b
[a_val, b_val] = solve([eqn1, eqn2], [a, b]);

disp('a 的值为:');
disp(a_val);
disp('b 的值为:');
disp(b_val);

% Euler-Lagrange 方程
% d/dx (L_y_prime) - L_y = 0
eqn = L_y - diff(L_y_prime, x)  == 0;

% 简化结果，检查方程是否成立
solution = simplify(eqn);
disp('Euler-Lagrange 方程结果:');
disp(solution);%输出为symtrue则表示满足Euler-Lagrange 方程

% 显式检查方程是否为零
if isequal(solution, symtrue)
    disp('假设的 y(x) 形式满足 Euler-Lagrange 方程。');
else
    disp('假设的 y(x) 形式不满足 Euler-Lagrange 方程。');
end

% 最优解 y(x)
y_optimal = subs(y, [a, b], [a_val, b_val]);
disp('最优解 y*(x) 为:');
disp(y_optimal);

% 重新计算 y_prime 以替换 a, b
y_prime_optimal = diff(y_optimal, x);

% 计算泛函的最优值 J(y*)
J = int(0.5*y_prime_optimal^2 + y_optimal*y_prime_optimal + y_prime_optimal + y_optimal, x, 0, 2);
disp('最优泛函值 J(y*) 为:');
disp(J);

% 设置 x 的范围
x_vals = linspace(0, 2, 100);

% 计算最优解 y*(x)
y_optimal_func = subs(y_optimal, x, x_vals);


% 绘制最优函数 y*(x)
figure;
plot(x_vals, y_optimal_func, 'LineWidth', 2);
xlabel('x');
ylabel('y*(x)');
title('最优函数 y*(x)');
grid on;
