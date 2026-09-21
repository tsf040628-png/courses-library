clear;clc;close all;
%输入评估矩阵的上下限aL，aU,得出权重的上下限WL，WU
%   此处显示详细说明
aL=[-10 -10 -10 -10 -10].*100;
aU=[10 10 10 10 10].*100;
narvs=size(aL,2);       % 问题维度
temp=aL';
xmin=temp(:)';
temp=aU';
xmax=temp(:)';

E=0.2;                   %期望目标函数的最小值
maxnum=50; 
particlesize=50;
goal=round(particlesize/10);
c1=2;                   %每个粒子的个体学习因子，加速度常数
c2=2;                   %每个粒子的社会学习因子，加速度常数
w=0.6;                  %惯性因子
vmax=(xmax-xmin)/6;
v=repmat(xmax-xmin,particlesize,1).*rand(particlesize,narvs);
for i=1:particlesize
    x(i,:)=unifrnd(xmin(1,5),xmax,1,5);
end
fitness=@(x) func(x,narvs);

for i=1:particlesize
    f(i)=fitness(x(i,:));
end
personalbest_x=x;
personalbest_faval=f;
% [Y,I]=sort(f);
% globalbest_x=x(I,:);
[globalbest_faval,i]=min(personalbest_faval);
globalbest_x=personalbest_x(i,:);
k=1;
x(:,:)=x(:,:)+v(:,:);
while (k<=maxnum)
    if mod(k,10) == 0
        a=1;
    end
    for i=1:particlesize                %计算粒子的个体极值与全局极值
        f(i)=fitness(x(i,:));
        if f(i)<personalbest_faval(i)
            personalbest_faval(i)=f(i);
            personalbest_x(i,:)=x(i,:);
        end
    end
    [globalbest_faval,i]=min(f);
    globalbest_x=x(i,:);
%     [globalbest_faval,i]=min(personalbest_faval);
%     globalbest_x=personalbest_x(i,:);
% [Y,I]=sort(f);
% globalbest_x=x(I,:);
% globalbest_x(goal+1:maxnum+goal,:)=globalbest_x(:,:);
% globalbest_x(1:goal,:)=repmat(globalbest_x(1,:),goal,1);
    for i=1:particlesize
        v(i,:)=w*v(i,:)+c1*rand*(personalbest_x(i,:)-x(i,:))...
            +c2*rand*(globalbest_x-x(i,:));
        for j=1:narvs
            if v(i,j)>vmax(j)
                v(i,j)=vmax(j);
            elseif v(i,j)<-vmax(j)
                v(i,j)=-vmax(j);
            end
        end
        x(i,:)=x(i,:)+v(i,:);
        for j=1:narvs
            if x(i,j)>xmax(j)
                x(i,j)=xmax(j);
            elseif x(i,j)<xmin(j)
                x(i,j)=xmin(j);
            end
        end
    end
    [globalbest_faval]=min(personalbest_faval);
     globalbest_x2=personalbest_x(i,:);
    ff(k,:)=globalbest_faval;
    ffx(k,:)=globalbest_x2;
%     if globalbest_faval<E
%         break
%     end
%           figure(2)
%           for i= 1:particlesize
%           plot(x(i,1),x(i,2),'*')
%           end
    k=k+1;
end
figure(1)
plot(1:length(ff),ff)           %至此得到最优权重。
disp(ff(end,:))
disp(ffx(end,:))


