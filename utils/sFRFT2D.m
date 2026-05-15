function F_sep = sFRFT2D(f_2d, a_opt1, a_opt2)
% 计算 可分二维FRFT
% 输入：
%   f_2d    - 输入二维Chirp信号
%   a_opt1  - x方向最优FRFT阶数
%   a_opt2  - y方向最优FRFT阶数
% 输出：
%   F_sep   - 可分FRFT聚焦结果
F_sep = frft22d(f_2d, [a_opt1, a_opt2]);
end