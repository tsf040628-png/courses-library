% function f = func(x,D)      %D为维数
%     sum = 0;
%     for i = 1:D-1
%         sum = sum + (x(i)^2+x(i+1))^2;
%     end
%     f = sum;
% end

% function f = func(x,D)      %D为维数
%     sum = 0;
%     for i = 1:D-1
%         sum = sum + (100*(x(i+1)-x(i)^2)^2+(x(i)-1))^2;
%     end
%     f = sum;
% end

function f = func(x,D)      %D为维数
    sum = 0;
    for i = 1:D
        sum = sum + (x(i)^2-10*cos(2*pi*x(i))+10)^2;
    end
    f = sum;
end


% function f = func(x,D)      %D为维数
%     D=2;
%     f=-(  exp(  (-(x(1)^2+x(2)^2)+0.5*x(1)*x(2)  )/8  )  )*cos(  4* (  x(1)^2+x(2)^2+0.5*(x(1)*x(2)) )^0.5  );
% end





