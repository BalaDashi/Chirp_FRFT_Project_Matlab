function f_2d = generate_chirp_signal(N, c1, c2, phi, sigma_x)
% 生成耦合二维Chirp信号（含旋转、高斯窗）
% 输入：N-目标尺寸, phi-旋转角, sigma_x-高斯窗参数
% 输出：f_2d-加窗后的二维Chirp信号

% 1. 生成大尺寸坐标
N_big = N*2;
[x_big, y_big] = meshgrid(linspace(-1, 1, N_big));
dx_big = max(x_big(1,:)) - min(x_big(1,:));
dy_big = max(y_big(:,1)) - min(y_big(:,1));

% 2. 正交旋转
phi_rad = deg2rad(phi);
x_rot_big =  x_big*cos(phi_rad) + y_big*sin(phi_rad);
y_rot_big = -x_big*sin(phi_rad) + y_big*cos(phi_rad);

% 3. 生成大尺寸Chirp
f_2d_big = real(exp(1i * pi * (c1 * x_rot_big.^2 + c2 * y_rot_big.^2)));

% 4. 居中裁剪
s = (N_big - N)/2 + 1;
e = (N_big + N)/2;
f_crop = f_2d_big(s:e, s:e);

% 5. 生成高斯窗 + 加窗
[x, y] = meshgrid(linspace(-1/2, 1/2-1/N, N));
gauss_window = exp(-(x.^2/(2*sigma_x^2) + y.^2/(2*sigma_x^2)));
f_2d = f_crop .* gauss_window;
end