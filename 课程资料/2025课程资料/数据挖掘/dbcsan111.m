clc; clear; close all

% ===============================
% 1. 黑点坐标（列号=A→1,...,K→11）
% ===============================
% 1) 直接字母+数字输入（第一列字母=列，第二列数字=行）
points_letters = { ...
    'A', 2;
    'A', 3;
    'A', 4;
    'B', 1;
    'B', 5;
    'C', 2;
    'C', 3;
    'C', 4;
    'C', 8;
    'D', 8;
    'D', 9;
    'E', 5;
    'E', 8;
    'F', 4;
    'G', 3;
    'G', 4;
    'H', 2;
    'H', 4;
    'H', 7;
    'H', 11;
    'I', 3;
    'I', 4;
    'I', 5;
    'I', 7;
    'I', 8;
    'I', 9;
    'I', 10;
    'I', 11;
    'J', 7;
    'J', 11 };

% 2) 转成数值坐标供 DBSCAN 使用：第一列字母 → 数字；第二列数字原样
N = size(points_letters,1);
points_num = zeros(N,2);
for i = 1:N
    points_num(i,1) = letter2idx(points_letters{i,1});  % 列: A->1, B->2, ...
    points_num(i,2) = points_letters{i,2};              % 行: 数字
end
points = points_num;  % 若后面代码用变量名 points，则覆盖




% ===============================
% 2. 参数设置
% ===============================
epsilon = 2;       % ε=2个格距
minpts  = 5;       % MinPts=5
distFcn = @(x,y) sum(abs(x - y), 2);  % 曼哈顿距离

% ===============================
% 3. 执行 DBSCAN 聚类
% ===============================
idx = dbscan(points, epsilon, minpts, 'Distance', distFcn);
numClusters = max(idx);  % 簇数（自动适应）
fprintf('检测到 %d 个聚类簇。\n', numClusters);

% ===============================
% 4. 可视化（实心点 + 自适应颜色）
% ===============================
% 4. 可视化（实心点 + 自适应颜色）— 行用 A..K
% ===============================
figure; hold on; grid on; axis equal;

% 轴范围（按数据自动）
xlim([0.5, max(points(:,1))+0.5]);
ylim([0.5, max(points(:,2))+0.5]);

% ==== 只修“标注”，不改数据与绘制 ====
nCols = max(points(:,1));   % 列数(数字)
nRows = max(points(:,2));   % 行数(用于 A..K)

xlim([0.5, nCols+0.5]);
ylim([0.5, nRows+0.5]);

rowLabels = arrayfun(@(k) char('A'+k-1), 1:nRows, 'UniformOutput', false);

set(gca, ...
    'XTick', 1:nCols, ...                 % X 轴是列 → 数字 1..nCols
    'YTickLabel', 1:nCols, ...
    'YTick', 1:nRows, ...                 % Y 轴是行 → A..K
    'XTickLabel', rowLabels, ...
    'YDir', 'reverse');                   % 让行1在上、行K在下（表格视觉）

ylabel('列 (1–11)');
xlabel('行 (A–K)');                       % 自动适配 nRows>11 也能工作
title(sprintf('DBSCAN 聚类结果（\\epsilon=%g, MinPts=%d，曼哈顿距离）', epsilon, minpts));

% 颜色映射（自适应簇数）
if numClusters > 0
    cmap = lines(numClusters);
else
    cmap = [0.5 0.5 0.5];
end

% 绘制各簇
for k = 1:numClusters
    clusterPts = points(idx==k,:);
    if ~isempty(clusterPts)
        scatter(clusterPts(:,1), clusterPts(:,2), 80, 'filled', ...
            'MarkerFaceColor', cmap(k,:), 'MarkerEdgeColor', 'k');
    end
end

% 绘制噪声点（-1）
noisePts = points(idx==-1,:);
if ~isempty(noisePts)
    scatter(noisePts(:,1), noisePts(:,2), 60, 'filled', ...
        'MarkerFaceColor', [0.6 0.6 0.6], 'MarkerEdgeColor', 'k');
end

% ===============================
% 5. 核心点标识（若为空则不画）
% ===============================
corePts = [];
for i = 1:size(points,1)
    neighbors = sum(sum(abs(points - points(i,:)),2) <= epsilon);
    if neighbors >= minpts
        corePts = [corePts; points(i,:)];
    end
end
if ~isempty(corePts)
    plot(corePts(:,1), corePts(:,2), 'kp', 'MarkerFaceColor','y', 'MarkerSize',11);
end

% ===============================
% 6. 图例
% ===============================
legendEntries = arrayfun(@(k) sprintf('簇%d',k), 1:numClusters, 'UniformOutput', false);
if ~isempty(noisePts), legendEntries{end+1}='噪声'; end
if ~isempty(corePts),  legendEntries{end+1}='核心点'; end
if ~isempty(legendEntries), legend(legendEntries, 'Location', 'bestoutside'); end
% ===== 在核心点绘制代码之后追加：输出核心点坐标（行字母, 列数字） =====

% 小工具：字母 -> 序号（支持 AA, AB, ...）
%% === 将坐标映射为“列字母+行数字”的标签，如 E8、F7 ===
idx2letter = @(v) arrayfun(@(k) char('A'+k-1), v, 'UniformOutput', false);
colLetters = idx2letter(points(:,1));     % 列：数字 -> 字母 A,B,...
rowNums    = points(:,2);                 % 行：数字保留
labels     = string(colLetters) + string(rowNums);  % "E8" 这样的标签

%% === 计算核心/边缘/噪声（与聚类一致的距离与参数） ===
N = size(points,1);
coreMask = false(N,1);
for i = 1:N
    % 与你聚类一致的“曼哈顿”半径 ε 邻域计数（含自身）
    neighbors = sum(sum(abs(points - points(i,:)),2) <= epsilon);
    if neighbors >= minpts
        coreMask(i) = true;
    end
end
noiseMask  = (idx == -1);             % 噪声/孤立
borderMask = (idx > 0) & ~coreMask;   % 边缘：被分到簇但非核心

%% === 排序函数（先按列字母，再按行数字） ===
[~, orderCol] = sort(colLetters);  % A..Z
[~, orderRow] = sort(rowNums);     % 1..N
% 更稳妥的“列优先”排序索引
[~, orderLex] = sortrows([double(char(colLetters)), rowNums]); 

format_list = @(S) strjoin(S, ',');   % "E8,F7,..." 的拼接

%% === 按簇输出 ===
for k = 1:numClusters
    inCluster   = (idx == k);
    coreList    = labels( inCluster & coreMask );
    borderList  = labels( inCluster & borderMask );

    % 排序
    [~, sCore]   = sortrows([double(char(colLetters(inCluster & coreMask))),   rowNums(inCluster & coreMask)]);
    [~, sBorder] = sortrows([double(char(colLetters(inCluster & borderMask))), rowNums(inCluster & borderMask)]);
    coreList   = coreList(sCore);
    borderList = borderList(sBorder);

    coreStr   = format_list(coreList);
    borderStr = format_list(borderList);
    if strlength(borderStr)==0, borderStr = ""; end

    if ~isempty(borderStr)
        fprintf('簇%d: 核心[%s] 边缘[%s]\n', k, coreStr, borderStr);
    else
        fprintf('簇%d: 核心[%s]\n', k, coreStr);
    end
end

%% === 噪声/孤立点输出 ===
isoList = labels(noiseMask);
if ~isempty(isoList)
    [~, sIso] = sortrows([double(char(colLetters(noiseMask))), rowNums(noiseMask)]);
    isoList = isoList(sIso);
    fprintf('孤立: %s\n', format_list(isoList));
else
    fprintf('孤立: （无）\n');
end


function idx = letter2idx(s)
    s = upper(char(string(s)));
    assert(all(isstrprop(s,'alpha')), '仅接受字母，如 A, K, AA...');
    idx = 0;
    for k = 1:numel(s)
        idx = idx*26 + (double(s(k)) - double('A') + 1);
    end
end
