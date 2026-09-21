function J=health(bacterial,Bacterial,d_attract,h_repelent,w_attract,w_repelent,s)
J=bacterial.Cost;
Jcc=0;
s=numel(Bacterial);
for i=1:s
    temp1=exp( -w_attract*sum((bacterial.Position-Bacterial(i).Position).^2 ));
    temp2=exp( -w_repelent*sum((bacterial.Position-Bacterial(i).Position).^2 ));
    Jcc=Jcc-d_attract*temp1+h_repelent*temp2;
end
J=J+Jcc;

end


