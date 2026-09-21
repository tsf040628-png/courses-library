

%% DMBFO
%DQN2BFO216_100hv 文件夹中是DQN独立运行30次的结果，nbact=16
%  load('DQN50_10_10_0.8439hv.mat');
load('DQN5mubiao2.mat');
number=30;
avrghv=[];
% avrgsp=[];
avrgnrep=[];
for i=1:number
    temphv=avrg(i).hv;
%     tempsp=avrg(i).sp;
    avrghv=[avrghv;temphv];
%     avrgsp=[avrgsp;tempsp];
end
DQNMhv = mean(avrghv,1);                %BFO16_8_8hv 从这里开始运行程序，该文件中保存的是BFO独立运行30次的结果（nbact=16）
% DQNMsp = mean(avrgsp,1); 
% Msp=[0.5644,Msp];               % 初始条件下，sp为无穷大
DQNMhv=[0.5644,DQNMhv];               %添加初始hv
% DQNMsp=[0,DQNMsp];

%% BFO
% load('BFO50_8_8_0.8406hv.mat');
load('BFO5mubiao.mat');
avrghv=[];
% avrgsp=[];
avrgnrep=[];
for i=1:number
    temphv=avrg(i).hv;
%     tempsp=avrg(i).sp;
    avrghv=[avrghv;temphv];
%     avrgsp=[avrgsp;tempsp];
end
BFOMhv = mean(avrghv,1);                %BFO16_8_8hv 从这里开始运行程序，该文件中保存的是BFO独立运行30次的结果（nbact=16）
% BFOMsp = mean(avrgsp,1); 
BFOMhv=[0.5644,BFOMhv];               %添加初始hv
% BFOMsp=[0,BFOMsp];

%% MOPSO
number=5;
% load('MOPSO50_100_hv0.8335-sp0.0066-nrep183.7.mat');
% load('MOPSO2-50_100_hv0.8371-sp0.0065-nrep206.7667.mat');
load('MOPSO5mubiao.mat')
avrghv=[];
% avrgsp=[];
avrgnrep=[];
for i=1:number
    temphv=avrg(i).hv;
%     tempsp=avrg(i).sp;
    avrghv=[avrghv;temphv];
%     avrgsp=[avrgsp;tempsp];
end
PSOMhv = mean(avrghv,1);                %BFO16_8_8hv 从这里开始运行程序，该文件中保存的是BFO独立运行30次的结果（nbact=16）
% PSOMsp = mean(avrgsp,1); 
PSOMhv=[0.5644,PSOMhv];               %添加初始hv
% PSOMsp=[0,PSOMsp];

%% GSOMP
% load('MOPSO50_100_hv0.8335-sp0.0066-nrep183.7.mat');
% load('MOPSO2-50_100_hv0.8371-sp0.0065-nrep206.7667.mat');
load('GSOMP5mubiao.mat')
avrghv=[];
% avrgsp=[];
avrgnrep=[];
for i=1:number
    temphv=avrg(i).hv;
%     tempsp=avrg(i).sp;
    avrghv=[avrghv;temphv];
%     avrgsp=[avrgsp;tempsp];
end
GSOMPMhv = mean(avrghv,1);                %BFO16_8_8hv 从这里开始运行程序，该文件中保存的是BFO独立运行30次的结果（nbact=16）
% PSOMsp = mean(avrgsp,1); 
GSOMPMhv=[0.5644,GSOMPMhv];               %添加初始hv
% PSOMsp=[0,PSOMsp];

%% 作图
X1=linspace(0,100,101);   
X2=linspace(0,100,65);
figure(1)
hold on
plot(X1,DQNMhv,'r-*','markersize',2);
plot(X2,BFOMhv,'b-*','markersize',2);
plot(X1,PSOMhv,'k-*','markersize',2);
plot(X1,GSOMPMhv,'m-*','markersize',2);
legend('DMBFO','BFO','MOPSO','GSOMP');
xlabel('折合迭代次数');
ylabel('HV指标');
gca_h = gca;
set(gca_h, 'YGrid', 'on','XGrid', 'on')
set(gca,'box','on');
hold off

% figure(2)
% hold on
% plot(X1,DQNMsp,'r-*','markersize',2);
% plot(X2,BFOMsp,'b-*','markersize',2);
% plot(X1,PSOMsp,'k-*','markersize',2);
% legend('DMBFO','BFO','MOPSO');
% xlabel('折合迭代次数');
% ylabel('SP指标');
% gca_h = gca;
% set(gca_h, 'YGrid', 'on','XGrid', 'on')
% set(gca,'box','on');
% hold off



clear