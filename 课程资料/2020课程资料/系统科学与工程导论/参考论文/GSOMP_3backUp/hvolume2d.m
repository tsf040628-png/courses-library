function h=hvolume2d(P,x)
    S=sortrows(P);
    h=0;
    if (not(length(P))==0)
        k=length(S(:,1));
        for i=1:k
            if(i==1)
                h= h + (x(1)-S(i,1)) *  (x(2)-S(i,2)) * (x(3)-S(i,3))* (x(4)-S(i,4))* (x(5)-S(i,5));
            else
                h= h + (x(1)-S(i,1)) *  (S(i-1,2)-S(i,2)) *  (S(i-1,3)-S(i,3)) *  (S(i-1,4)-S(i,4)) *  (S(i-1,5)-S(i,5));
            end
        end
    end

       

