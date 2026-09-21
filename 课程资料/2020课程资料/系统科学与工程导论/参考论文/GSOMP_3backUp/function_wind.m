function [f_1,f_2] = function_wind(x)
global bus;
%x=[48.8259000000000,21.5127000000000,22.0947000000000,12.2237000000000,12,1.05000000000000,1.03740000000000,1.00990000000000,1.01720000000000,1.07810000000000,1.07430000000000,9,6.39900000000000,9,5.51550000000000,6,2.63070000000000,3.56010000000000,6,4.95790000000000,6,3.30610000000000,6,2.89090000000000];
casename = 'case30test';
%rp = rpgenerated; %[48.8261 21.5126 22.1414 12.2482  12.0529] 除去平衡发电机出力  OPF得到的
%rp=[48.8261; 21.5126; 22.1414; 12.2482; 12.0529;];
if nargin==1
    %run('C:\Users\YUANZHENG\Desktop\GSO_OPF\case30test.m');
    global bus;
    global numberofsample;
    tfval = zeros(numberofsample,1);
    wind_speed = zeros(numberofsample,5);
    wind_power = zeros(numberofsample,5);
    global  windenvironment;   % wind environment in each generartion for MOGSO
    
%     windspeedwucha=0.2; % 风速误差
    windspeed_mean=[9.3 15 7.6 8.7 6.5];  %[4.3 7.5 5.6 3.7 6.5];  
    windspeed_sd=0.08*windspeed_mean; % 风速预测均方差，为8%, 周玮SCI论文
    mu=windspeed_mean;
    sigma=windspeed_sd;
%    wind_speed=normrnd(mu,sigma);  % 随机生成5*1的风速行向量；
%     windspeed_lower=(1-windspeedwucha)*windspeed;
%     windspeed_upper=(1+windspeedwucha)*windspeed;
%     c=(2*windspeedwucha*windspeed)./((-log(1 - 0.97))^(1/2));     % 威布尔分布c参数，0.97可调
                     % 风机所处节点       lam                 Vmin  
%     wind_parameters = [2 7 10 16 24; c;windspeed_lower];

    X = lhsdesign(numberofsample,5,'smooth','off','criterion','correlation'); % 拉丁超立方采样加施密特排序出来的是概率值  于晗电自论文
    
    for i = 1:numberofsample   %（模特卡洛模拟建议做1000次，拉丁超立方采样取400）        
                       % 风机所处节点       lam                 Vmin  
%      wind_parameters = [2 7 10 16 24; 1.9 1.6 1.1 1.3 0.9;4.3 7.5 5.6 3.7 6.5];       
%      wind_speed(i,:)= windspeedrand(wind_parameters(2,:),wind_parameters(3,:));
%      wind_speed(i,:)=normrnd(mu,sigma);  % 直接高斯分布采样
       wind_speed(i,:)= norminv(X(i,:),mu,sigma);
       wind_power(i,:)=windpowermodel(wind_speed(i,:));
       windPtoBus=30*wind_power(i,:);
       windenvironment(i,:)=windPtoBus;
%      这个是错误的  windPtoBus=[0.149581810346551,0.519574681369328,0.380938070477211,0.310632603707391,1.56756555005508];% 这样做保证每次所处环境一样！
       bus(7,3)=22.8-windenvironment(i,1);   % 将产生的风功率（有功功率）读入到case30test.m Bus数组中！
       bus(10,3)=5.8-windenvironment(i,2);   % 无功功率怎么处理？？？
       bus(16,3)=3.5-windenvironment(i,3);
       bus(24,3)=8.70-windenvironment(i,4);
       bus(30,3)=10.6-windenvironment(i,5);
       global bus
%       [tfval(i)]=CalFitnessnew(casename,x,1); % 第一个目标
       pop_size=size(x);
       pop_size=pop_size(2);
       for j=1:pop_size
         [tfval(i,j)]=CalFitnessnew(casename,x(:,j),1); % 第一个目标
       end
%       [hfval(i)]=CalFitnessnew(casename,x,2); % 第二个目标
    end
%        f_1 = sum(tfval)/numberofsample+numberofsample*std(tfval);
%        f_2 = sum(hfval)/numberofsample+numberofsample*std(hfval);
%        fval =[f_1; f_2];

        % 将均值和方差同时作为目标函数，以体现效益性和抗扰性的对立统一，物理意义更为明显
        f_1 = sum(tfval)/numberofsample;
        f_2 = 10^0*std(tfval);
%         f_2 = 0;
%         for j = 1:numberofsample
%             if tfval(j)> f_1
%                f_2 = f_2 + (tfval(j)-f_1);
%             end
%         end
%         f_2 = f_2/numberofsample
        fval =[f_1,f_2];
         
% 
%          % 只优化节点电压偏差和稳定指数偏差
%          f_1 = sum(tfval)/numberofsample;
%          f_2 = sum(hfval)/numberofsample;
%          fval =[f_1; f_2];
       
  else
    fval = CalFitnessnew(casename);
  end
end
   
