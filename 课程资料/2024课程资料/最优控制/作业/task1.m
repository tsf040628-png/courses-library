% 定义x的取值范围
x1 =0:0.1:3;
x2=0:0.1:1.5;
% 计算对应的y值
y1 = -x1+3;
y2=x2;

% 绘制函数曲线
plot(x2, y2,'r-','LineWidth', 2);
hold on;
plot(x1, y1,'g-','LineWidth', 2);
hold on;

% 绘制点与原点的连线
n = 6;
xPoints = linspace(0, 3, n);
yPoints = -xPoints + 3;
for i = 1:n
    plot([0, xPoints(i)], [0, yPoints(i)], 'r--', 'LineWidth', 1);
end
xlim([0 3]);
ylim([0 3]); 
xlabel('t');
ylabel('x');

legend('x*(t)最优轨线', '终端曲线', '点与原点的连线','Location', 'best');

% 显示网格
grid on;