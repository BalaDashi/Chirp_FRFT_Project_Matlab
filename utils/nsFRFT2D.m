function F_NS = nsFRFT2D(f_2d, a_opt1, a_opt2, phi)
% 计算 非可分二维FRFT（旋转校正+FRFT+逆旋转）
% 输入：
%   f_2d    - 输入二维Chirp信号
%   a_opt1  - x方向最优FRFT阶数
%   a_opt2  - y方向最优FRFT阶数
%   phi     - 解耦角（°）
% 输出：
%   F_NS    - 非可分FRFT聚焦结果

% 1. 估计最优旋转角
% phi_est = estimate_rotation_angle(f_2d);
% 2. 旋转信号
f_rot = imrotate(f_2d, phi, 'bilinear', 'crop');   
% 3. 可分FRFT
F_2 = frft22d(f_rot, [a_opt1, a_opt2]);            
% 4. 逆旋转复原
F_NS = imrotate(F_2, -phi, 'bilinear', 'crop'); 
end