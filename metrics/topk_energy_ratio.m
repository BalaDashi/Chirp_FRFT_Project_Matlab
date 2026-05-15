function R = topk_energy_ratio(I, k)
if nargin<2
    k = 1;  % 最大1个
end
E = sort(abs(I(:)).^2, 'descend');
total = sum(E);
if total<1e-12
    R=0;return;
end
R = sum(E(1:k)) / total;
end