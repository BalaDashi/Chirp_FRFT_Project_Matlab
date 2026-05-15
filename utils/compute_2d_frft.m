function [F_sep, F_NS] = compute_2d_frft(f_2d, N, phi, N_big)
% 计算可分/非可分2D FRFT
% 输入：f_2d-输入信号, N-尺寸, phi-旋转角, N_big-大尺寸
% 输出：F_sep-可分FRFT, F_NS-非可分FRFT

% 计算采样率
[x_big, y_big] = meshgrid(linspace(-1, 1, N_big));
dx_big = max(x_big(1,:)) - min(x_big(1,:));
dy_big = max(y_big(:,1)) - min(y_big(:,1));
Fs_x = N_big / dx_big ;
Fs_y = N_big / dy_big ;

% 计算最优阶数
c1 = 16 *4*4/dx_big^2;
c2 = 7 *4*4/dy_big^2;
a_opt1 = mod(2/pi*acot(-c1/ Fs_x^2*N ),4);
a_opt2 = mod(2/pi*acot(-c2/ Fs_y^2*N ),4);

% 1. 可分2D FRFT
F_sep = frft22d(f_2d, [a_opt1, a_opt2]);

% 2. 非可分2D FRFT
phi_est = estimate_rotation_angle(f_2d);
f_rot = imrotate(f_2d, phi_est, 'bilinear', 'crop');   
F_2 = frft22d(f_rot, [a_opt1, a_opt2]);            
F_NS = imrotate(F_2, -phi_est, 'bilinear', 'crop'); 
end