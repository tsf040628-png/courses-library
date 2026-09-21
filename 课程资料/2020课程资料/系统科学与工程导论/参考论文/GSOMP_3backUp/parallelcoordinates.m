function parallelcoordinates(data)%data格式是(num,n)
labels = {'AW', 'LM', 'VM', 'SVSM','EGC'}; 

Population = load('D:\010-work space-工作台\201-华科-研究-EV-Improve\含风电的电网调度\Many-Objective\Simulation Code\Version 0.0\15_DataSaving\GSOMP_population_270.mat');
Population = Population.fvaluesNew;

%为了作图好看，删除“顶端的元素”
[~,max_index] = max(data);
data(max_index,:) = [];

[~,nVar] = size(data); 
[low, high] = bounds(data, 1);
data = (data - low) ./ (high - low);%归一化

%为了作图好看，删除“顶端的元素”
[~,max_index] = max(data);
data(max_index,:) = [];

%执行筛选算法
addpath('D:\010-work space-工作台\201-华科-研究-EV-Improve\含风电的电网调度\Many-Objective\Simulation Code');
[FitnessValue,Best_Individual,Parameter] = BalancedChoose(data);

tickLen = .05;
nTick = [2,2,2,2,2];

x = repelem(1 : nVar, nTick); 
y = cell2mat(arrayfun(@(k) 0 : 1 / (k - 1) : 1, nTick,'UniformOutput',false));
tickX = [x; x - tickLen; nan + x]; 
tickY = [y; y; nan + y]; 
tickLabel = compose('%6.3f', y .* repelem(high - low, nTick) + repelem(low, nTick)); %将归一化的数据还原为原来的刻度

%画出：线、竖直坐标轴、刻度
figure color w 
hex_color = '609DCA';
line_color = [hex2dec(hex_color(1:2)),hex2dec(hex_color(3:4)),hex2dec(hex_color(5:6))];
line_color = line_color / 255;
line(1 : nVar,data,'color',line_color);   %data-low./high-low将数据归一化
line(repmat(1 : nVar, 2, 1), repmat([0; 1], 1, nVar), 'color', 'k', 'lineWidth', 1) 
line(tickX(:), tickY(:), 'color', 'k', 'lineWidth', 1) 

%画出选择的Best_Individual
Individual_line_ = line(1:nVar,Best_Individual);
hex_color = 'FF5B4E';
line_color = [hex2dec(hex_color(1:2)),hex2dec(hex_color(3:4)),hex2dec(hex_color(5:6))];
line_color = line_color / 255;
Individual_line_.Color = line_color;
Individual_line_.LineWidth = 2;
Individual_line_.Marker = '*';
Individual_line_.MarkerSize = 10;

text(x(:) - tickLen, y(:), tickLabel(:), 'HorizontalAlignment', 'right'); %纵坐标
text(1 : nVar, 1.02 + zeros(1, nVar), labels, ... 
    'HorizontalAlignment', 'center', 'VerticalAlignment', 'bottom') %横坐标
axis tight off

%作第二个图,fitness的图
figure(2)
%将Fitness与最后一列的对应
[SortLast,lastindex] = sort(data(:,end));
ReOrderFitness = FitnessValue(lastindex);
fprintf('Minimum Fitness value is %f\n',min(FitnessValue));
fprintf('Maximum Fitness value is %f\n',max(FitnessValue));

[~,OrderIndex] = sort(ReOrderFitness);
%设计颜色
Start_Color = [0,160,233]./255;
End_Color   = [29,32,136]./255;
F_Length = max(size(ReOrderFitness));
%分块画上色块
Cir = circshift(SortLast,1);
Cir(1) = 0;
Width = SortLast - Cir;%计算宽度
%BarStart = sum(Width(1:i));
Start = 0;
Steps = 1/F_Length;
Count = 0;
End = 0;
for i = 1:F_Length
    if Width(i) < 1e-6
        Count = Count + 1;
    else
        End = End + max(Count*Steps,Steps);
        Color = Start_Color + (End_Color - Start_Color)*OrderIndex(i)/F_Length;
        line([1;1],[Start;End],'color',Color,'LineWidth',10);
        Start = End;
        Count = 0;
    end
    hold on
end
axis tight off

%作第三个图,标识颜色大小的
figure(3)
for i = 1:F_Length
    Color = Start_Color + (End_Color - Start_Color)*i/F_Length;
    line([1;1],[i;i+1],'color',Color,'LineWidth',10);
    hold on
end
axis tight off
end