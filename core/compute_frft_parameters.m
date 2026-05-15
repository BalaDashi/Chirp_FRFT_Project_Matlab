function a_opt = compute_frft_parameters(N, chirp_cycle)
% 计算FRFT全局公共参数（仅main调用）
N_big = 2*N;
x_big = linspace(-1, 1, N_big);
dx_big = max(x_big(1,:)) - min(x_big(1,:));
Fs = N_big / dx_big;

c = chirp_cycle *4*4/dx_big^2;
a_opt = mod(2/pi*acot(-c/ Fs^2*N ),4);

end