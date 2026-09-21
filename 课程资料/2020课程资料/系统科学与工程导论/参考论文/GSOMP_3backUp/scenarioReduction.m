function [ Wind_P,Wind_Q,Posibility,initial,final ] = scenarioReduction
SampleTimes = 400;%默认每个风田的风机是完全相同的

%5风田
NumFarms = 5;
NumTurbines = [20,20,20,20,20];%行向量,每个风田的风机数
ForcastSpeed = [4.3,7.5,5.6,8.9,6.5];%行向量,每个风田的预估风速
mu_wind = [0,0,0,0,0];%%预测误差的均值
%%%
sd_wind = (0.08*ForcastSpeed).^2;
%1风田
% NumFarms = 1;
% NumTurbines = [30];%行向量,每个风田的风机数
% ForcastSpeed = [9.3];%行向量,每个风田的预估风速
% mu_wind = [0];
% sd_wind = (0.08*ForcastSpeed).^2;

%LHS_CD
%计算出forecast speed error,第二项是协方差矩阵？
delta_v = lhsnorm(mu_wind,diag(sd_wind),SampleTimes,'off');
delta_v = delta_v';%转为p*n：5x400
L = [];
%随机打乱L阵-CD
for m=1:NumFarms
    L = [L;randperm(SampleTimes)];
end
corrL = corrcoef(L');
D = chol(corrL,'lower');
G = inv(D)*L;
[~,G_order] = sort(G,2);
L = G_order;
delta_v_LHSCD = delta_v;
for k=1:NumFarms
    for j=1:SampleTimes
        delta_v_LHSCD(k,j) = delta_v(k,L(k,j));
    end
end
p_v = normcdf(delta_v_LHSCD,mu_wind(1),sd_wind(1));
p_v = mean(p_v,1);
p_v = p_v./sum(p_v);
Posibility0=p_v;
%scenarios reduction
reserved_num = 20;
while(size(delta_v_LHSCD,2) > reserved_num)
    distance = zeros(size(delta_v_LHSCD));
    mean_v = mean(delta_v_LHSCD,2);
    for i=1:size(delta_v_LHSCD,2)-1
        for j=i:size(delta_v_LHSCD,2)
            if(i==j)
                distance(i,j) = inf;
            else
                distance(i,j) = max([1,norm(delta_v_LHSCD(:,i)-mean_v),norm(delta_v_LHSCD(:,j)-mean_v)])*...
                    norm(delta_v_LHSCD(:,i)-delta_v_LHSCD(:,j));
                distance(j,i) = distance(i,j);
            end
        end
    end
    if(size(delta_v_LHSCD,2)==400)
        initial=distance;
    end
    distance(end,end) = inf;
    [dt,index] = min(distance,[],2);
    exp_dt = zeros(1,size(delta_v_LHSCD,2));
    for i=1:size(delta_v_LHSCD,2)
        exp_dt(i) = p_v(i)*distance(i,index(i));
    end
    [~,delete_num] = min(exp_dt);
    delta_v_LHSCD(:,delete_num) = [];
    p_v(index(delete_num)) = p_v(index(delete_num)) + p_v(delete_num);
    p_v(delete_num) = [];
end
    distance = zeros(size(delta_v_LHSCD));
    mean_v = mean(delta_v_LHSCD,2);
    for i=1:size(delta_v_LHSCD,2)-1
        for j=i:size(delta_v_LHSCD,2)
            if(i==j)
                distance(i,j) = inf;
            else
                distance(i,j) = max([1,norm(delta_v_LHSCD(:,i)-mean_v),norm(delta_v_LHSCD(:,j)-mean_v)])*...
                    norm(delta_v_LHSCD(:,i)-delta_v_LHSCD(:,j));
                distance(j,i) = distance(i,j);
            end
        end
    end
final=distance;
data=ForcastSpeed(1)+delta_v(1,:);
plot(data,'o');
hold on;
data1=ForcastSpeed(1)+delta_v_LHSCD(1,:);
data2=[];
positions=[];
for i=1:length(data1)
    pos=find(data==data1(i));
    positions=[positions,pos(1)];
    data2=[data2,data(pos)];
end
plot(positions,data2,'+r');
[Wind_P,Wind_Q] = speed2power(ForcastSpeed,delta_v_LHSCD,NumTurbines);
[Wind_P0,Wind_Q0] = speed2power(ForcastSpeed,delta_v,NumTurbines);
% plot(Wind_P(1,:),Wind_P(2,:),'o');
Posibility = p_v;

wp = Wind_P.*repmat(Posibility,size(Wind_P,1),1);
disp('Initial:');
disp(sum(sum(wp)));
wp0 = Wind_P0.*repmat(Posibility0,size(Wind_P0,1),1);
disp('Reserved:');
disp(sum(sum(wp0)));
end

