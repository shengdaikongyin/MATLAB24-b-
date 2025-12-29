
% 问题三：多工序多零配件
clc; clear;

p = 0.1*ones(1,8);
c = [2 8 12 2 8 12 8 12];
t = [1 1 2 1 1 2 1 2];
price = 200; loss = 40;

good = prod(1-p);
E = good*price - (1-good)*loss - sum(c) - sum(t);

disp('多工序期望收益=');
disp(E);
