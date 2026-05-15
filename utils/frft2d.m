function Faf2 = frft2d(f, a)
% 二维分数阶傅里叶变换 (2D Fractional Fourier Transform)
% 基于一维FRFT的可分离性实现
%
% 输入:
%   f  - 输入的二维信号（矩阵）
%   a  - 变换阶数，可以为以下两种形式:
%        1) 标量: 对两个维度使用相同的阶数 a
%        2) 1x2向量 [a_row, a_col]: 对行和列分别指定阶数
% 输出:
%   Faf2 - 二维分数阶傅里叶变换结果

[m, n] = size(f);

% 解析阶数参数
if isscalar(a)
    a_row = a;
    a_col = a;
elseif isvector(a) && length(a) == 2
    a_row = a(1);
    a_col = a(2);
else
    error('参数 a 必须是标量或长度为2的向量 [a_row, a_col]');
end

% 先对每一列做一维FRFT，再对每一行做一维FRFT
% 注意：此顺序可互换，但需保持一致
Faf2 = zeros(m, n);

% 第一步：对每一列（第二个维度）做FRFT，阶数为 a_col
for j = 1:n
    Faf2(:, j) = frft(f(:, j), a_col);
end

% 第二步：对每一行（第一个维度）做FRFT，阶数为 a_row
for i = 1:m
    Faf2(i, :) = frft(Faf2(i, :)', a_row)'; % 注意转置以适应列向量输入
end

end