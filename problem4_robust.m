
% 问题四：考虑抽样误差的稳健决策
clc; clear;

p_hat = 0.1;
sigma = 0.02;
N = 10000;
profit = zeros(N,1);

for i=1:N
    p = min(max(normrnd(p_hat,sigma),0),1);
    profit(i) = (1-p)*56 - p*6 - 4 - 18 - 6;
end

fprintf('考虑不确定性的平均收益=%.2f\n',mean(profit));
