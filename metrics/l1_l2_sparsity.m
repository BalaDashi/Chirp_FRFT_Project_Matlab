function S = l1_l2_sparsity(I)
% 计算L1/L2稀疏性指标，数值越大 → 能量/系数越集中
coeff = abs(I(:)); 
n = length(coeff);

if sum(coeff) == 0
    S = 0;
    return;
end

l1_norm = sum(coeff);
l2_norm = norm(coeff, 2);
S = (l1_norm / l2_norm) / sqrt(n); 
end