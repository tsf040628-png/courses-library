function i = geti(num)
    % 方案一：scrounger随机取一个producer作为跟随对象
    r = rand(1);
    bd = [0 1/num];
    i = 1;
    for ite = 1:10
        if (r>=bd(1) & r<bd(2))
            break;            
        else
            bd = bd+1/num;
        end
        i = i+1;
    end