function b = transP(Position)
%将bacteria中的变量position转化为实际的节点编号
%   此处显示详细说明
A = [18 19 20 33 7 6 5 4 3 2 0 0 0 0 0 0
     9 10 11 12 13 14 34 0 0 0 0 0 0 0 0 0
     33 21 35 11 10 9 8 0 0 0 0 0 0 0 0 0
     6 7 8 34 15 16 17 36 32 31 30 29 28 27 26 25
     3 4 5 6 25 27 28 37 24 23 22 0 0 0 0 0]';
 a=size(Position,2);
 b=[];
 for i=1:a
     b=[b,A(Position(i),i)];
 end

end

