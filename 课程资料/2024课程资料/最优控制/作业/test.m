% 定义x的取值范围
x1 =0:0.1:4;
x2=0:0.001:1;

% 计算对应的y值，使用.^进行元素级的幂运算
y = x2.^(1/3);
y2=1./x1;

% 绘制函数曲线
plot(x2, y,'r-','LineWidth', 2);
hold on;
plot(x1, y2,'g-','LineWidth', 2);

xlabel('t');
ylabel('x');

legend('x*(t)最优轨线', '终端曲线', 'Location', 'best');
xlim([0 3]);
ylim([0 3]); 
% 显示网格
grid on;