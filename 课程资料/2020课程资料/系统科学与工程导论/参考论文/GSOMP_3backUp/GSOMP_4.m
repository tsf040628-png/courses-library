function [fvaluesNewIter,hv] = GSOMP_4(fname, ...
    NDim,MaxIter,flagDirec,numObjec,initProducer,rangersPercent,pursuitAngleCoefficient, ...
    turingAngleCoefficient,lmaxCoefficient,initAngle,aCoefficient,bCoefficient,direcDul,c1,c2,NumCoeffi,PopSize)
% Group Search Optimizer with Multiple Producers for multiobject optimization in Matlab
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Input Arguments:
%   fname       - the name of the evaluation .m function
%   NDim        - dimension of the evalation function
%   MaxIter     - maximum iteration
%   numObjec    - number of producers
%   initProducer - Producer Init. can be empty
%   rangersPercent - Percentage of ranger
%   pursuitAngleCoefficient
%   turingAngleCoefficient
%   lmaxCoefficient
%   initAngle
%   aCoefficient
%   bCoefficient
%   direcDul
%   c1
%   c2
%   NumCoeffi

% Output Arguments:
%       archiveNew  -   NDim*n          非占优解集，n is a certain number
%       fvaluesNew  -   n*objectNum     n is a certain number

%准备工作
clear final initial



%数据存档准备
basepath = 'D:\010-work space-工作台\201-华科-研究-EV-Improve\含风电的电网调度\Many-Objective\Simulation Code\Version 0.0\';
dailypath = strcat(basepath,'15_DataSaving\');
filenamebase = 'GSOMP_population_';

%%计算数据准备
%个体上下限
Individual_Bound=[20,80;15,50;10,35;10,30;12,40;0.950000000000000,1.05000000000000;0.950000000000000,1.10000000000000;0.950000000000000,1.10000000000000;0.950000000000000,1.10000000000000;0.950000000000000,1.10000000000000;0.950000000000000,1.10000000000000;1,17;1,17;1,17;1,17;0,6;0,6;0,6;0,6;0,6;0,6;0,6;0,6;0,6;];

fvaluesNewIter = struct('fvaluesNewIter',{1:MaxIter});
fiter = 1;%存储Archive用到的序号标签。
outFlagCount = 0;
flag=0;
iteration = 0;
tourSize = 2;
NumCoeffi0 = 0;

fprintf('Initinal parameter...\n');
%初始化搜索角
angle=initAngle.*ones(NDim-1,PopSize);   % Initialize head angle
%初始化个体上下限
Individual_LowerBound = Individual_Bound(:,1);
Individual_UpperBound = Individual_Bound(:,2);
%初始化种群(population)
population =  rand(NDim, PopSize).*(Individual_UpperBound-Individual_LowerBound)+ Individual_LowerBound;     % Initialize swarm population
%初始化生产者
if ~isempty(initProducer)
    if size(initProducer, 2)>PopSize
        population = initProducer(:, 1:PopSize);
    else
        population(:,1:size(initProducer,2)) = initProducer;
    end
end

%初始化r - 使用LowerBound与UpperBound的差作为相减值，乘上因子
r = sqrt( sum((Individual_Bound(:,2)-Individual_Bound(:,1)).^2));
r = r*lmaxCoefficient/2;
%扩展为距离
distance=r*ones(NDim,PopSize);
a = aCoefficient * round( ((NDim+1)^.5) );
b = bCoefficient * round( ((NDim+1)^.5) );
%计算方向 direction
direction = distance_Transformation(PopSize,NDim,flagDirec,angle,direcDul);
%保证没有执行域外的个体：以下的三行操作是：检测-修改-再检测（强行限幅）
OutFlag = population<Individual_LowerBound | population>Individual_UpperBound;
population = population - OutFlag.*circshift(distance.*direction,0);
population  = getPopInspace( population, Individual_LowerBound, Individual_UpperBound);
%执行函数字符串
exexutefunction=strcat(fname,'(population)');
%计算函数------MULTY TO MANY
[fvalue1, fvalue2, fvalue3] = eval(exexutefunction);
fvalMulti = [fvalue1; fvalue2; fvalue3];
% Arhcive Parameter %问题非常大
archiveOld = [];
fvaluesOld = [];
% 获取最佳个体
[ archiveNew, fvaluesNew,fbestvals(1,1:numObjec),indexs(1,1:numObjec) ] = ...
    getArchiveProducer( fvalMulti', population, fvaluesOld, archiveOld, numObjec );
archiveOld = archiveNew;
fvaluesOld = fvaluesNew;
% 分别找到最佳的个体
bestmembers = population(:,indexs);
oldangle=angle;
oldindexs=indexs;    % oldindex=index;
badcounters = zeros(1,PopSize);    % badcounter=0;

%% 主循环
running_time = 0;%总计时
while(flag == 0) && (iteration < MaxIter)
    fprintf('Running %d iteration, start clocking...\n',iteration);
    % 进程计数
    t_start = clock;
    iteration = iteration +1;
    % 参数扩展
    NumCoeffi0 = NumCoeffi0 + NumCoeffi;
    numShift = 1;
    produceri = 0;
    %对每个个体进行处理
    for j=1:PopSize
        R1 = randn(1);
        R2 = rand(NDim-1,1);
        R3 = rand(NDim, 1);
        R4 = rand(NDim, 1);
        if ismember(j,indexs)
            %% 生产者行动环节
            % 个体出现在最优个体中：则为生产者，以下为生产者步骤
            % ===========================================================
            produceri = produceri + 1;
            SamplePosition=[];
            SampleAngle=[];
            SampleValue=[];
            %=========pursuitAngleCoefficient===========================================================
            leftangle=pursuitAngleCoefficient*(pi/(a^2)/2).*R2+angle(:,j);      %trun left, the angle range between new and old direction is \in [0,pi/a^2]
            rightangle=-pursuitAngleCoefficient*(pi/(a^2)/2).*R2+angle(:,j);    %trun right, the angle range between new and old direction is \in [0,pi/a^2]
            distance(:,j)=r*randn(size(distance, 1), 1);
            %坐标变换
            direction = distance_Transformation(PopSize,NDim,flagDirec,angle,direcDul);
            % ==========================numObjec====================================
            if badcounters(1,j)>=a    % If the producer can not find a better area after $a$ iterations
                angle(:,j)=oldangle(:,j);   %it will turn its head back to zero degree
            end
            SamplePosition = [SamplePosition,population(:,j)];
            SampleAngle = [SampleAngle,angle(:,j)];
            SampleValue = [SampleValue; fvalMulti(:, j)'];
            
            % Look Straight
            StraightPosition=population(:,j)+circshift(distance(:,j).*direction(:,j),-unidrnd(NumCoeffi0+floor(iteration/numShift)));
            Outflag=(StraightPosition>Individual_UpperBound | StraightPosition<Individual_LowerBound);
            StraightPosition=StraightPosition-Outflag.*circshift(distance(:,j).*direction(:,j),-unidrnd(NumCoeffi0+floor(iteration/numShift)));
            StraightPosition = getPopInspace( StraightPosition, Individual_LowerBound, Individual_UpperBound);
            Outflag=(StraightPosition>Individual_UpperBound | StraightPosition<Individual_LowerBound);
            if Outflag ==0
            else
                StraightPosition = getPopInspace( StraightPosition, Individual_LowerBound, Individual_UpperBound);
            end
            Straightfunction=strcat(fname,'(StraightPosition)');
            %评价直走
            [ Straightfvalue1, Straightfvalue2, Straightfvalue3 ] = eval(Straightfunction);
            SamplePosition = [SamplePosition,StraightPosition];
            SampleAngle = [SampleAngle,angle(:,j)];
            SampleValue = [SampleValue; [Straightfvalue1, Straightfvalue2, Straightfvalue3] ];
            
            % Look left
            direction = distance_Transformation(PopSize,NDim,flagDirec,angle,direcDul);
            
            LeftPosition=population(:,j)+circshift(distance(:,j).*direction(:,j),-unidrnd(NumCoeffi0+floor(iteration/numShift)));
            Outflag=(LeftPosition>Individual_UpperBound | LeftPosition<Individual_LowerBound);
            LeftPosition=LeftPosition-Outflag.*circshift(distance(:,j).*direction(:,j),-unidrnd(NumCoeffi0+floor(iteration/numShift)));
            LeftPosition = getPopInspace( LeftPosition, Individual_LowerBound, Individual_UpperBound);
            Outflag=(LeftPosition>Individual_UpperBound | LeftPosition<Individual_LowerBound);
            if Outflag == 0
            else
                LeftPosition = getPopInspace( LeftPosition, Individual_LowerBound, Individual_UpperBound);
            end
            Leftfunction=strcat(fname,'(LeftPosition)');
            %评价左侧的结果
            [ Leftfvalue1, Leftfvalue2, Leftfvalue3] = eval(Leftfunction);
            SamplePosition = [SamplePosition,LeftPosition];
            SampleAngle = [SampleAngle,leftangle(:)];%去掉(:)===========================
            SampleValue = [SampleValue; [Leftfvalue1, Leftfvalue2, Leftfvalue3] ];
            
            % Look right
            %坐标变换
            direction = distance_Transformation(PopSize,NDim,flagDirec,angle,direcDul);
            RightPosition=population(:,j)+circshift(distance(:,j).*direction(:,j),-unidrnd(NumCoeffi0+floor(iteration/numShift)));
            Outflag=(RightPosition>Individual_UpperBound | RightPosition<Individual_LowerBound);
            RightPosition=RightPosition-Outflag.*circshift(distance(:,j).*direction(:,j),-unidrnd(NumCoeffi0+floor(iteration/numShift)));
            RightPosition = getPopInspace( RightPosition, Individual_LowerBound, Individual_UpperBound);
            Outflag=(RightPosition>Individual_UpperBound | RightPosition<Individual_LowerBound);
            if Outflag ==0
            else
                RightPosition = getPopInspace( RightPosition, Individual_LowerBound, Individual_UpperBound);
            end
            Rightfunction=strcat(fname,'(RightPosition)');
            %评价右侧的结果
            [ Rightfvalue1, Rightfvalue2, Rightfvalue3 ] = eval(Rightfunction);
            SamplePosition = [SamplePosition,RightPosition];
            SampleAngle = [SampleAngle,rightangle(:)];
            SampleValue = [SampleValue; [Rightfvalue1, Rightfvalue2, Rightfvalue3] ];
            
            %得到三次行进后的最佳点---这里需要讨论一下
            [fbestdirectionval, bestdirection] = getBestOfSampleValue(SampleValue, SamplePosition,produceri);
            %进行最佳点替换
            population(:,j)=SamplePosition(:,bestdirection);
            %评价种群是否找到了最佳个体
            % ==========================numObjec====================================
            if bestdirection ~= 1   % if the member find a better place
                oldangle(:,j)=angle(:,j);
                angle(:,j)=SampleAngle(:,bestdirection);
                badcounters(1,j) = 0;
            else                    % if the member stays
                badcounters(1,j) = badcounters(1,j)+1;
                %==============turingAngleCoefficient=======================================================
                angle(:,j) =  turingAngleCoefficient*pi/(a^2).*R2+angle(:,j); % Turn pi/(a^2)/2 and sample a new direction
                %===========================================================================================
            end
            %不为Productor的，视为Scrounger 和 Ranger，由概率进行分类
        else
            angle(1:NDim-1,j) = turingAngleCoefficient*pi/(a^2).*R2+angle(1:NDim-1,j);
            
            if rand(1)>rangersPercent   % Scroungers perform scrounging %equation(7)
                %% 跟随者步骤
                archiveNewI = getArchiveNewI(archiveNew, fvaluesNew, tourSize);
                try
                    %总是报错，不知道原因！
                    distance(:,j) = c1 * R3.*(bestmembers(:,geti(numObjec)) - population(:,j)) + ...
                        c2 * R4.*(archiveNewI - population(:,j));
                catch
                    pause;
                end
                population(:,j) = population(:,j) + distance(:,j);
            else    % Rangers perform ranging
                %% 游荡者步骤
                distance(:,j)=r*b*randn(NDim,1);
                %坐标变换
                direction = distance_Transformation(PopSize,NDim,flagDirec,angle,direcDul);
                population(:,j) = population(:,j) + circshift(distance(:,j).*direction(:,j),-unidrnd(NumCoeffi0+floor(iteration/numShift)));
            end
        end
    end
    
    %% 种群检测、存储
    OutFlag = population<Individual_LowerBound | population>Individual_UpperBound;
    population = population - OutFlag.*circshift(distance.*direction,-unidrnd(NumCoeffi0+floor(iteration/numShift)));
    population = getPopInspace( population, Individual_LowerBound, Individual_UpperBound);
    
    % 评价种群
    [fvalue1, fvalue2, fvalue3] = eval(exexutefunction);
    fvalMulti = [fvalue1; fvalue2; fvalue3];
    %=========getArchive=================================================
    % zjp 2011-01-31
    [ archiveNew, fvaluesNew,  fbestvals(1,1:numObjec),indexs(1,1:numObjec) ] = ...
        getArchiveProducer( fvalMulti', population, fvaluesOld, archiveOld,  numObjec );
    archiveOld = archiveNew;
    fvaluesOld = fvaluesNew;
    
    %==============save for plot convergence=====================================
    fvaluesNewIter(fiter).fvaluesNewIter = fvaluesNew;
    fvaluesNewIter(fiter).archiveNewIter = archiveNew;%======================
    fiter = fiter + 1;
    
    bestmembers = population(:,indexs);
    Bests(iteration,:) = fbestvals(1,1:numObjec);
    
    P=[1000,100,10^5];
    hv(iteration,:) = mexPPPA(fvaluesNew,P,3000,8);
    plot(hv,'o');
    drawnow
    
    %% 循环结束-格式化输出并存储进文件-Iterations Output
    t_stop = clock;
    iteration_time = etime(t_stop,t_start);%计时结束
    running_time =running_time+iteration_time;
    
    fprintf('This iteration running %4.0fs, Program running %4.0fs.\n',iteration_time,running_time);
    fprintf('--------------------------------------------------------\n');
    %保存数据
    save([dailypath,strcat(filenamebase,num2str(iteration))],'population','fvaluesNew');
end
end

%flagDirec表示是否进行坐标变换,换为函数---He
function direction = distance_Transformation(PopSize,NDim,flagDirec,angle,direcDul)
if flagDirec == 1
    i = NDim - direcDul;
    j = 1;
    angleRep = repmat(angle(:,j), 1, direcDul);
    angleTri = angleRep(end-direcDul+1:end, :);
    angleTril = angleTri.*(tril(ones(direcDul, direcDul), 0));
    direction(i:NDim-1, j) = sin(angle(i-1:NDim-2, j)) .* prod(cos(angleTril))';
    direction(NDim, j) = sin(angle(NDim-1, j));
    direction = repmat(direction, 1, PopSize);
else
    for j=1:PopSize
        direction(1,j)=prod(cos(angle(1:NDim-1,j)));
        for i=2:NDim-1
            direction(i,j)=sin(angle(i-1,j)).*prod(cos(angle(i:NDim-1,j)));
        end
        direction(NDim,j)=sin(angle(NDim-1,j));
    end
end
end

% 为跟随者选取生产者对象
function i = geti(num)
% 方案一：scrounger随机取一个producer作为跟随对象
r = rand(1);
bd = [0 1/num];
i = 1;
for ite = 1:10
    if (r>=bd(1) && r<bd(2))
        break;
    else
        bd = bd+1/num;
    end
    i = i+1;
end
end

% 对个体进行限幅-懒得改了
function  population = getPopInspace( population, Individual_LowerBound, Individual_UpperBound)
OutFlag = population<Individual_LowerBound | population>Individual_UpperBound;
aa = 1;
if ( OutFlag==0 )
else
    if aa == -1
    elseif aa == 0   %方案一
        population = max(population, Individual_LowerBound);
        population = min(population, Individual_UpperBound);
    elseif aa == 1  %方案二
        population = population - Individual_LowerBound;
        rrem = rem(population,Individual_UpperBound-Individual_LowerBound);
        outFlagL = population < 0;
        population = population + Individual_LowerBound + outFlagL.*(-rrem) - population.*outFlagL;
        outFlagU = population > Individual_UpperBound;
        population = population - outFlagU.*(rrem) - population.*outFlagU + Individual_UpperBound.*outFlagU;
    end
end
end