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

% temp2=[];
% for i=1:row
%     temp2=find(Reachable(i,:)==1);
%     temp2=[];       %请在这里设置断点 temp2表示第i行的可达集
% end
% 
% temp3=[];
% for i=1:row
%     temp3=find(Reachable(:,i)==1);
%     temp3=[];       %请在这里设置断点 temp3表示第i行的前因集
% end

test=[
    1 0 0 0 1 0 1
    0 1 0 0 0 0 0
    0 0 1 0 1 1 0
    0 1 0 1 0 0 0
    0 0 0 0 1 0 0
    0 0 1 0 1 1 0
    0 0 0 0 1 0 1];
str = booljiao(test,test');
str2 = boolbing(test,test');
row = 7;
trans = bibao(str2,row);
% %%%%%强连通子集划分Strongly connected subset
% str = booljiao(Reachable,Reachable');
% str1 = sum(str,2);
% temp = find(str1 ~= 1);
% 
% 
% %%%%%%%%%传递闭包
% trans = boolbing(Reachable,Reachable');
% trans1 = sum(trans,2);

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
























