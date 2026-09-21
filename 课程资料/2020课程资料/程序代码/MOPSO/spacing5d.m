%% Spacing Metric 可以求解任意维度
%% 值越小表明解越均匀 当所有解都一样时SP为0
function sp=spacing5d(rep)
n=numel(rep);
cost=zeros(n,5);
for i=1:n
    cost(i,:)=rep(i).Cost';
end
[~,nn]=size(cost(i,:));
dis=zeros(n,1);
mindis=zeros(n,1);
avg=0;
temp=zeros(n,1);
for i=1:n                       %计算第i个点到第其他所有点的距离中的最小值
    for j=1:n
        if i==j
            dis(j)=inf;
        else                    %计算第i个点到第j个点的距离
            dis(j)=0;
            for dim=1:nn
                dis(j)=dis(j)+(cost(i,dim)-cost(j,dim))^2;
            end
            dis(j)=sqrt(dis(j));
        end
    end
    mindis(i)=min(dis);
end
avg=mean(mindis);
for k=1:n
    temp(k)=(avg-mindis(k))^2;
end
sp=sqrt(1/(n-1)*sum(temp));
end
 %% https://blog.csdn.net/qq_40458671/article/details/88601195