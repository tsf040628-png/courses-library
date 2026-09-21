clear;clc;
row = 20;   %该问题研究的对象都为方阵
adjacency=zeros(row,row);
adjacency(1,5)=1;
adjacency(2,5)=1;
adjacency(3,5)=1;adjacency(3,13)=1;
adjacency(4,8)=1;
adjacency(5,8)=1;adjacency(5,13)=1;
adjacency(6,5)=1;adjacency(6,19)=1;
adjacency(7,8)=1;adjacency(7,16)=1;
adjacency(8,13)=1;
adjacency(9,11)=1;adjacency(9,16)=1;
adjacency(10,8)=1;adjacency(10,9)=1;
adjacency(11,17)=1;
adjacency(12,16)=1;
adjacency(13,19)=1;
adjacency(14,13)=1;
adjacency(15,16)=1;
adjacency(16,15)=1;adjacency(16,17)=1;
adjacency(17,14)=1;adjacency(17,16)=1;
adjacency(18,19)=1;
adjacency(19,13)=1;
adjacency(20,18)=1;
%%%%%%%%%%%%%%%%%%%%% 求可达矩阵
Reachable =bibao(adjacency,row);

%%%%%强连通子集划分Strongly connected subset
str = booljiao(Reachable,Reachable');
str1 = sum(str,2);
temp = find(str1 ~= 1);


%%%%%%%%%传递闭包
trans = bibao(boolbing(Reachable,Reachable'),row);
trans1 = sum(trans,2);

%%%%%%%%%% 级别划分 强连通为19,13和 15,16,17
temp = Reachable;
a=[19,15,16];
temp(a,:)=[];
temp(:,a)=[];
Re_reduce = temp;
E0=ones(1,size(Re_reduce,1));
RE0 = Re_reduce * E0';%13

L=find(RE0==1);
E0(1,L)=0;
RE1 = Re_reduce * E0'; %8,14,18

L=find(RE1==1);
E0(1,L)=0;
RE2 = Re_reduce * E0'; %4,5,17,20

L=find(RE2==1);
E0(1,L)=0;
RE3 = Re_reduce * E0'; %1,2,3,6,7,11,12

L=find(RE3==1);
E0(1,L)=0;
RE4 = Re_reduce * E0'; %9

L=find(RE4==1);
E0(1,L)=0;
RE5 = Re_reduce * E0'; %10

%%%%%%%%%%%%%%求得骨架缩减矩阵。验证正确、
Im=eye(size(Re_reduce,1));
Sk_reduce=(Re_reduce-Im)-boolcheng((Re_reduce-Im),(Re_reduce-Im));


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%求得连接矩阵（闭包矩阵）
function [Reachable ]=bibao(adjacency,row)
Reachable = eye(row);
for i=1:row
    if i==1
        temp = adjacency;
    else
        temp = boolcheng(temp,adjacency);
    end
    Reachable = boolbing(Reachable,temp);
end
end

%%%%%%%%%%%%%% 定义基本运算 并 交 乘
function [C]=boolbing(A,B)
[m,n]=size(A);   %获取A的行数 A为方阵
C=zeros(m,n);
for i=1:m
    for j=1:n
        C(i,j)=max([A(i,j),B(i,j)]);
    end
end
end

 function [C]=booljiao(A,B)
[m,n]=size(A);   %获取A的行数
C=zeros(m,n);
for i=1:m
    for j=1:n
        C(i,j)=min([A(i,j),B(i,j)]);
    end
end
end       

function [C]=boolcheng(A,B)
[m,n]=size(A);   %获取A的行数
C=zeros(m,n);
for i=1:m
    for j=1:n
        temp=zeros(1,n);
        for k=1:n
            temp(1,k)=booljiao(A(i,k),B(k,j));
        end
        C(i,j)=max(temp);
    end
end
end
























