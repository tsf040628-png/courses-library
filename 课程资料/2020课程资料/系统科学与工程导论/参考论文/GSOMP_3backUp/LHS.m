  clear;
  number=200;
  windenvironment=zeros(number,1);
% 产生风速误差场景
windspeed_mean=[9.3];  %[4.3 7.5 5.6 3.7 6.5];  
windspeed_sd=0.08*windspeed_mean; % 风速预测均方差，为8%, 周玮SCI论文
mu=windspeed_mean;
sigma=windspeed_sd;
  X = lhsdesign(number,1,'smooth','off','criterion','correlation'); % 拉丁超立方采样加施密特排序出来的是概率值  于晗电自论文
    
    for i = 1:number   %（模特卡洛模拟建议做1000次，拉丁超立方采样取400）        
                       % 风机所处节点       lam                 Vmin  
%      wind_parameters = [2 7 10 16 24; 1.9 1.6 1.1 1.3 0.9;4.3 7.5 5.6 3.7 6.5];       
%      wind_speed(i,:)= windspeedrand(wind_parameters(2,:),wind_parameters(3,:));
%      wind_speed(i,:)=normrnd(mu,sigma);  % 直接高斯分布采样
       wind_speed(i,:)= norminv(X(i,:),mu,sigma);
       wind_power(i,:)=windpowermodel(wind_speed(i,:));
       windPtoBus=30*wind_power(i,:);
       windenvironment(i,:)=windPtoBus;
    end 