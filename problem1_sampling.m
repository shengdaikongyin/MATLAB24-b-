clc; clear;

% 标称次品率
p0 = 0.10;

% 显著性水平
alpha_reject = 0.05;   % 95% 信度下拒收
alpha_accept = 0.10;   % 90% 信度下接收

% 最大抽样容量搜索范围
n = 1:500;

% ---------- 初始化（非常关键） ----------
n95 = NaN;
n90 = NaN;

% ---------- 95% 信度：拒收 ----------
for i = 1:length(n)
    k = binoinv(1 - alpha_reject, n(i), p0);
    if binocdf(k, n(i), p0) <= alpha_reject
        n95 = n(i);
        break;
    end
end

% ---------- 90% 信度：接收 ----------
for i = 1:length(n)
    k = binoinv(alpha_accept, n(i), p0);
    if 1 - binocdf(k, n(i), p0) <= alpha_accept
        n90 = n(i);
        break;
    end
end

% ---------- 输出结果 ----------
if isnan(n95)
    fprintf('在 n ≤ %d 范围内，未找到满足 95%% 拒收条件的样本量。\n', max(n));
else
    fprintf('95%% 信度下拒收所需最小样本量 = %d\n', n95);
end

if isnan(n90)
    fprintf('在 n ≤ %d 范围内，未找到满足 90%% 接收条件的样本量。\n', max(n));
else
    fprintf('90%% 信度下接收所需最小样本量 = %d\n', n90);
end
