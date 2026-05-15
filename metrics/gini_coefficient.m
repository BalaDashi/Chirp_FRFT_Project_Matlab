function G = gini_coefficient(I)
% 计算图像（或变换域系数矩阵）的基尼系数
E = sort(abs(I(:)) .^ 2);
n = length(E);
if sum(E) == 0
    G = 0;
    return;
end
G = (2 * sum((1:n)' .* E)) / (n * sum(E)) - (n + 1) / n;
G = max(0, min(G, 1 - eps));
end