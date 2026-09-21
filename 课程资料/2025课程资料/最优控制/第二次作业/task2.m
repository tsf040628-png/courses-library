function solve_optimal_trajectory()
    %问题设置与初始猜测
    tf_guess = 1.5; 
    k_guess = 1;
    yguess = @(s) [k_guess * s * tf_guess;  
                   k_guess];                 
    solinit = bvpinit(linspace(0, 1, 10), yguess, tf_guess);

    %使用 bvp4c 求解器求解
    sol = bvp4c(@ode_fun, @bc_fun, solinit);

    %提取并展示结果
    tf_numerical = sol.parameters(1);
    k_numerical = sol.y(2,1); 
    
    fprintf('--- MATLAB 数值解 ---\n');
    fprintf('最终时间 tf = %.4f\n', tf_numerical);
    fprintf('最优轨线方程 x(t) = %.4f * t\n\n', k_numerical);
    
    fprintf('--- 解析解 ---\n');
    fprintf('最终时间 tf = 1.4464\n');
    fprintf('最优轨线方程 x(t) = 0.9032 * t\n');

    %绘图验证
    figure('Name', '最优轨线数值验证', 'NumberTitle', 'off');
    hold on;
    grid on;
    
    % 绘制目标曲线 phi(t)
    t_phi = linspace(0, 3, 200);
    phi = t_phi.^2 - 4*t_phi + 5;
    plot(t_phi, phi, 'r--', 'LineWidth', 2, 'DisplayName', '目标曲线 \phi(t) = t^2-4t+5');
    
    % 绘制计算出的最优轨线 x(t)
    t_optimal = linspace(0, tf_numerical, 100);
    x_optimal = k_numerical * t_optimal;
    plot(t_optimal, x_optimal, 'b-', 'LineWidth', 2.5, 'DisplayName', '计算出的最优轨线 x(t)');
    
    % 标记起点和终点
    plot(0, 0, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 8, 'DisplayName', '起点 (0,0)');
    plot(tf_numerical, x_optimal(end), 'kx', 'MarkerSize', 12, 'LineWidth', 2.5, 'DisplayName', '终点 (正交点)');
    
    % 设置图表属性
    title('最优轨线问题的 MATLAB 数值验证');
    xlabel('t');
    ylabel('x(t)');
    legend('show', 'Location', 'northwest');
    axis equal; % 保证坐标轴比例相同，可以直观看出正交关系
    hold off;

end

%定义微分方程系统
function dyds = ode_fun(s, y, p)

    tf = p(1); % p(1) 是未知参数 tf
    dyds = [y(2) * tf; 
            0];
end

%定义边界条件
function res = bc_fun(ya, yb, p)
    tf = p(1);
    k = yb(2); % x'(tf) = k
    % 边界条件残差向量 res，求解器会尝试让 res 的所有分量都变为 0
    res = [
        % 条件1: 初始条件 x(0) = 0
        ya(1) - 0;
        
        % 条件2: 终点条件 x(tf) = tf^2 - 4*tf + 5
        yb(1) - (tf^2 - 4*tf + 5);
        
        % 条件3: 横截条件 (正交条件)
        % 轨线 x(t)=kt 的斜率为 k
        % 目标曲线 phi(t) 在 t=tf 处的切线斜率为 phi'(tf) = 2*tf - 4
        % 两者正交，则斜率之积为 -1: k * (2*tf - 4) = -1
        k * (2*tf - 4) + 1;
    ];
end