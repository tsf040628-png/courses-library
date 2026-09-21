clear; clf; hold on; grid on; box on; axis equal

% 定义曲线 AOB: x1 = -1/2 * x2 * |x2|
x2_A_pos = linspace(0, 2, 400);
x1_A_pos = -0.5 * x2_A_pos .* abs(x2_A_pos);
x2_A_neg = linspace(-2, 0, 400);
x1_A_neg = -0.5 * x2_A_neg .* abs(x2_A_neg);

% 抛物线: x1 = -1/2 x2^2 + 3/2
x2_par = linspace(-2, 2, 800);
x1_par = -0.5 * x2_par.^2 + 1.5;

% 计算交点 P1'（数值求解）
f = @(x2) -0.5*x2.*abs(x2) - (-0.5*x2.^2 + 1.5);
x2_root = fzero(f, -1.2);            % 起始点取负值，求到第四象限交点
x1_root = -0.5 * x2_root * abs(x2_root);

% 定义 P1 和 O
P1 = [1, 1];
P1p = [x1_root, x2_root];
O = [0, 0];

% 画完整曲线
plot(x1_A_pos, x2_A_pos, 'b-', 'LineWidth', 1.5); % A 段（第二象限） - 蓝
plot(x1_A_neg, x2_A_neg, 'b-', 'LineWidth', 1.5); % B 段（第四象限） - 蓝
plot(x1_par, x2_par, 'k-', 'LineWidth', 1.5);     % 抛物线 - 黑

% 画坐标轴
xlim([-2, 2]);
ylim([-2, 2]);
plot([-2, 2], [0, 0], 'k-', 'LineWidth', 1); % x 轴
plot([0, 0], [-2, 2], 'k-', 'LineWidth', 1); % y 轴

% 标出 A 和 B
A_x2 = 1.75; A_x1 = -0.5 * A_x2^2;
B_x2 = -1.75; B_x1 = -0.5 * B_x2 * abs(B_x2);
text(A_x1, A_x2, '  A', 'FontSize', 12, 'Color', 'b');
text(B_x1, B_x2, '  B', 'FontSize', 12, 'Color', 'b');

% 标点 P1, P1', O
plot(P1(1), P1(2), 'ko', 'MarkerFaceColor','k');
text(P1(1)+0.03, P1(2)+0.03, 'P1(1,1)', 'FontSize', 12);

plot(P1p(1), P1p(2), 'mo', 'MarkerFaceColor','m');
text(P1p(1)-0.1, P1p(2)+0.01, sprintf('P1''(%.3f, %.3f)', P1p(1), P1p(2)), 'FontSize', 12, 'HorizontalAlignment', 'right');

plot(O(1), O(2), 'ks', 'MarkerFaceColor','k');
text(O(1)+0.03, O(2)+0.03, 'O', 'FontSize', 12);

% 绘制相轨迹
x2_min = min(P1p(2), P1(2));
x2_max = max(P1p(2), P1(2));
idx = find(x2_par >= x2_min & x2_par <= x2_max);
x1_seg = x1_par(idx);
x2_seg = x2_par(idx);
plot(x1_seg, x2_seg, 'r-', 'LineWidth', 2.5);
x2_A_seg = linspace(P1p(2), 0, 300);
x1_A_seg = -0.5 * x2_A_seg .* abs(x2_A_seg);
plot(x1_A_seg, x2_A_seg, 'r-', 'LineWidth', 2.5);

% 视图
xlabel('x1');
ylabel('x2');
title('x1-x2 平面相轨迹图');
xlim([-2, 2]);
ylim([-2, 2]);

