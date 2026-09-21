function [P,Q,probability]= PEM_WindSpeed
%%
%利用点估计法取2*n种风速
% mu=[7.6,9.3,8.7,15];%风速模型均值
mu=[3.6,5.8,4.9,15];%光伏模型均值
sigma=(0.08*mu).^2;%风速模型的标准差
numX=size(mu,2);%随机变量维度
lambda=zeros(numX,3);%初始化λki
% CentralMoment=zeros(numX,3);%初始化Mi(Xk)
lambda(:,2)=1;%对于正态分布，λk1=0，λk2=1，λk3=0
% syms x;
% expr1=(exp(-0.5 * ((x - mu(1))./sigma(1)).^2) ./ (sqrt(2*pi) .* sigma(1)))*((x-mu(1))^3);
% y=int(expr1,[-inf +inf])
Ksi=zeros(numX,2);%初始化位置系数ξkj
Probability=zeros(numX,2);%初始化概率密度Pkj
%计算位置系数ξkj  这里将根号中的2提出到根号外了
Ksi(:,1)=(lambda(:,3)+(-1)^(3-1)*sqrt(4*numX+lambda(:,3).^2))/2;
Ksi(:,2)=(lambda(:,3)+(-1)^(3-2)*sqrt(4*numX+lambda(:,3).^2))/2;
%计算概率密度Pkj
Probability(:,1)=((-1)^(3-1)*Ksi(:,3-1))./((Ksi(:,2)-Ksi(:,1))*numX);
Probability(:,2)=((-1)^(3-2)*Ksi(:,3-2))./((Ksi(:,2)-Ksi(:,1))*numX);
%计算估计点的位置
PointPosition=zeros(numX,2);%初始化估计点位置
PointPosition(:,1)=mu'+Ksi(:,1).*sigma';
PointPosition(:,2)=mu'+Ksi(:,2).*sigma';
%生成8个待估计的点
WindSpeed=repmat(mu',1,2*numX);%初始化场景
probability=zeros(1,2*numX);%初始化每种场景的概率
for i=1:numX
    WindSpeed(i,2*(i-1)+1)=PointPosition(i,1);
    probability(2*(i-1)+1)=Probability(i,1);
    WindSpeed(i,2*(i-1)+2)=PointPosition(i,2);
    probability(2*(i-1)+2)=Probability(i,2);
end
%%
%生成对应的风机出力
NumTurbines = [27,27,27,27];%每个风田的风机数
cosfai = 0.95;%功率因数

P=zeros(size(WindSpeed));%初始化风机有功出力
Q=zeros(size(WindSpeed));%初始化风机无功出力

%% 风电参数
% v_ra = 12.5;%额定风速
% v_ci = 4;%切入风速
% v_co = 20;%切出风速
% P_ra = 0.075;%MW 风机额定有功输出
% a = P_ra*v_ci^3/(v_ra^3-v_ci^3);
% b = P_ra/(v_ra^3-v_ci^3);

%% 光伏参数
Is=1000;    %标准光照强度W/m2
Kc=300;     %光电转换效率达到最大时的光照强度W/m2
Pr=75000;   %设计的光伏发电系统额定容量单位为Wm2，其物理意义为单位面积的额定功率乘以系统面积。

%%
for i=1:size(WindSpeed,1)
    for j=1:size(WindSpeed,2)
        v = WindSpeed(i,j);%风速
        %% 风电功率计算公式
%         if(v < v_ci || v > v_co)
%             P(i,j) = 0;
%         elseif(v < v_ra)
%             P(i,j) = (a+b*v^3)*NumTurbines(i);
%         elseif(v <= v_co)
%             P(i,j) = P_ra*NumTurbines(i);
%         end
        %% 光伏功率计算公式
        It=v*80;    %80为此处的转换系数，即照度与风速数值的比例。
        if(It < Kc )
            P(i,j) = Pr/(Is*Kc)*It^2*NumTurbines(i);
        elseif(It < Is )
            P(i,j) = Pr/Is*It*NumTurbines(i);
        else
            P(i,j) = Pr*NumTurbines(i);
        end
        P(i,j)=P(i,j)/1000000;   %单位转换，将光伏的W转换为MW
        
        
    end    
end
PP=mean(P,2);
Q = P./cosfai*sqrt(1-cosfai^2);   
end
