%function  [f_1,f_2,f_3] = function2(x)
x=[42.93765209
21.69436752
21.27914917
22.35406343
34.35253196
1.031496665
1.013574835
1.031334047
1.011077098
1.068572307
1.009999495
9.35444677
5.302559352
9.006421775
7.823766981
5.281734964
4.688852183
2.387648616
0.110111018
1.514319933
3.817261984
3.771438471
4.291551175
3.499173016];

casename = 'case30test';
global bus;
    %run('C:\Users\YUANZHENG\Desktop\GSO_OPF\case30test.m');
    global  windenvironment;   % wind environment in each generartion for MOGSO
    global  numberofsample;
    for i = 1:numberofsample   %（模特卡洛模拟建议做1000次，拉丁超立方采样取400）        
                       % 风机所处节点       lam                 Vmin  
%      wind_parameters = [2 7 10 16 24; 1.9 1.6 1.1 1.3 0.9;4.3 7.5 5.6 3.7 6.5];       
%      wind_speed(i,:)= windspeedrand(wind_parameters(2,:),wind_parameters(3,:));
%      wind_speed(i,:)=normrnd(mu,sigma);  % 直接高斯分布采样
%      这个是错误的  windPtoBus=[0.149581810346551,0.519574681369328,0.380938070477211,0.310632603707391,1.56756555005508];% 这样做保证每次所处环境一样！
       bus(7,3)=22.8-windenvironment(i);   % 将产生的风功率（有功功率）读入到case30test.m Bus数组中！
%        bus(10,3)=5.8-windenvironment(i,2);   % 无功功率怎么处理？？？
%        bus(16,3)=3.5-windenvironment(i,3);
%        bus(24,3)=8.70-windenvironment(i,4);
%        bus(30,3)=10.6-windenvironment(i,5);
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
%         f_2 = 10^0*std(tfval);
%         f_2 = 0;
%         for j = 1:numberofsample
%             if tfval(j)> f_1
%                f_2 = f_2 + (tfval(j)-f_1);
%             end
%         end
%         f_2 = f_2/numberofsample;
      % fval =[f_1,f_2];
      ccc=tfval';
      for i=1:pop_size
%          f_1(i) = sum(tfval(:,i))/numberofsample;
           shu=tfval(:,i); 
           shu1=shu(shu>f_1(i));
           f_2(i) = std(shu1);


%           f_2(i) = 0;
%           jishu=0;
%           for j = 1:numberofsample
%               if tfval(j,i)> f_1(i)
%                  f_2(i) = f_2(i) + (tfval(j,i)-f_1(i));
%                  jishu=jishu+1;
%               else
%                  f_2(i) = f_2(i);
%               end
%                  f_2(i) = f_2(i)/jishu;
%               end
      end
       fval =[f_1,f_2];
       
     for i=1:pop_size
           shu=tfval(:,i); 
           shu2=shu(shu<f_1(i));
           f_3(i) = std(shu2);
      end
       fval =[f_1,f_2,f_3];
      
%end
 
plot(f_1);
hold on;
plot(f_2);
