function [ P,Q ] = speed2power( forcast_v,delta_v,NumTurbines )
%forcast_v:1*p   delta_v:p*n   NumTurbines:1*n
cosfai = 0.95;
v_ra = 12.5;
v_ci = 4;
v_co = 20;
P_ra = 5;%MW
a = P_ra*v_ci^3/(v_ra^3-v_ci^3);
b = P_ra/(v_ra^3-v_ci^3);
P=zeros(size(delta_v));
Q=zeros(size(delta_v));
for i=1:size(delta_v,1)
    for j=1:size(delta_v,2)
        v = forcast_v(i)+delta_v(i,j);
        if(v < v_ci || v > v_co)
            P(i,j) = 0;
        elseif(v < v_ra)
            P(i,j) = (a+b*v^3)*NumTurbines(i);
        elseif(v <= v_co)
            P(i,j) = P_ra*NumTurbines(i);
        end
        Q(i,j) = P(i,j)/cosfai*sqrt(1-cosfai^2);
    end
end
end