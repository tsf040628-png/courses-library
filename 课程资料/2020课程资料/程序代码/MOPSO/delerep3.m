function rep=delerep3(rep)
%删除rep中的重复元素
%   按照no-dominate soultion 出现的顺序进行删除
nrep=numel(rep);
for i=1:nrep-1
    for j=i+1:nrep
        if rep(i).Cost==rep(j).Cost
            if rep(i).noi >= rep(j).noi
                rep(i).IsDominated=1;
            else
                rep(j).IsDominated=1;
            end
        end
    end
end

rep=rep(~[rep.IsDominated]);


end

