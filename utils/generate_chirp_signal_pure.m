function f_2d = generate_chirp_signal_pure(N, c1, c2, phi)
% 生成耦合二维Chirp信号（含旋转，不加高斯窗）
% 输入：N-目标尺寸, c1/c2-调频率, phi-旋转角(°)
% 输出：f_2d-纯二维Chirp信号（未加窗）

% 1. 生成大尺寸坐标
N_big = N*2;
[x_big, y_big] = meshgrid(linspace(-1, 1, N_big));

% 2. 正交旋转
phi_rad = deg2rad(phi);
x_rot_big =  x_big*cos(phi_rad) + y_big*sin(phi_rad);
y_rot_big = -x_big*sin(phi_rad) + y_big*cos(phi_rad);

% 3. 生成大尺寸Chirp
f_2d_big = real(exp(1i * pi * (c1 * x_rot_big.^2 + c2 * y_rot_big.^2)));

% 4. 居中裁剪
s = (N_big - N)/2 + 1;
e = (N_big + N)/2;
f_2d = f_2d_big(s:e, s:e);
end
