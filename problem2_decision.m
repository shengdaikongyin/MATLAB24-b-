
% 问题二：单工序决策枚举
clc; clear;

p1=0.1; c1=4; t1=2;
p2=0.1; c2=18; t2=3;
pf=0.1; ca=6; tf=3;
price=56; loss=6; cd=5;

profit = -inf; best=[];
for d1=0:1
 for d2=0:1
  for df=0:1
   for de=0:1
    good = (1-p1*d1)*(1-p2*d2)*(1-pf*df);
    cost = c1+c2+ca + d1*t1+d2*t2+df*tf + de*cd;
    E = good*price - (1-good)*loss - cost;
    if E>profit
        profit=E; best=[d1 d2 df de];
    end
   end
  end
 end
end

disp('最优策略[d1 d2 df de]=');
disp(best);
disp('最大期望收益=');
disp(profit);
