function [m]= windspeedrand(c,vmin)
% vmin=[4.3 7.5 5.6 3.7 6.5];
% c=[1.9 1.6 1.1 1.3 0.9];
  k=2;
  N=length(vmin);
  v=zeros(1,N); % 随机数
  m=zeros(1,N); % 返回的风速（向量）
  for i=1:N
     v(i)=rand();
     m(i)=(vmin(i)-c(i))*(-log(1 - v(i)))^(1/k) + vmin(i); % 累积函数反函数一般表达式！
  end
end


% % 随机产生风速
% v(1)=rand();
% m(1)=(23*(-log(1 - v(1)))^(1/2))/10 + 43/10; % 最小风速为4.3对应累积函数的反函数！
% 
% v(2)=rand();
% m(2)=(11*(-log(1 - v(2)))^(1/2))/2 + 15/2;
% 
% v(3)=rand();
% m(3)=(18*(-log(1 - v(3)))^(1/2))/5 + 28/5;
% 
% v(4)=rand();
% m(4)=(17*(-log(1 - v(4)))^(1/2))/10 + 37/10;
% 
% v(5)=rand();
% m(5)=(9*(-log(1 - v(5)))^(1/2))/2 + 13/2;
% 
% end




% for i=1:100
% v(i)=rand();
% m(i)=(23*(-log(1 - v(i)))^(1/2))/10 + 43/10;

% vmin=[4.3];
% syms v;
% Fv=sym(1-exp(-((v-vmin)/(c-vmin)).^k));
% Rand=finverse(Fv)  % 求反函数

% k=2;
% c=2;
% vmin=4.3;
% v=4.3:.1:20;
% fv=(k/(c-vmin))*((v-vmin)/(c-vmin)).^(k-1).*exp(-((v-vmin)/(c-vmin)).^k);
% plot(v,fv); %风速分布
% xlabel('v');
% ylabel('f(v)'); 



% k=2;
% c=2;
% vmin=4.3;
% v=4.3:.1:20;
% N=length(v);
% fv=zeros(1,N);
% for i=1:N
% if v(i)>4.3
% fv(i)=(k/(c-vmin))*((v(i)-vmin)/(c-vmin)).^(k-1).*exp(-((v(i)-vmin)/(c-vmin)).^k);
% else
% fv(i)=0;
% end
% end
% plot(v,fv); %风速分布
% xlabel('v');
% ylabel('f(v)'); 

% k=2;
% c=2;
% vmin=4.3;
% v=4.3:.1:20;
% N=length(v);
% Fv=zeros(1,N);
% for i=1:N
% if v(i)>4.3
% Fv(i)=1-exp(-((v(i)-vmin)/(c-vmin)).^k);
% else
% Fv(i)=0;
% end
% end
% plot(v,Fv); %风速分布
% xlabel('v');
% ylabel('F(v)'); 
% 
% k=2;
% c=2;
% vmin=7.5;
% syms v;
% Fv=sym(1-exp(-((v-vmin)/(c-vmin)).^k));
% finverse(Fv)  % 求反函数

% v=zeros(100,1);
% m=zeros(100,1);
% for i=1:100
% v(i)=rand();
% m(i)=(23*(-log(1 - v(i)))^(1/2))/10 + 43/10;
% end 


%  已知概率密度函数，如何生成随机数！
% 1 calculate the cumulative function (Not the density function), it will be in range (0, 1)

% 2 generate random number by 'rand', which will be (0, 1)

% 3 e.g., one random number is 0.6, substitute it into the cumulative function, you will get one random number from your designated distrubiton

