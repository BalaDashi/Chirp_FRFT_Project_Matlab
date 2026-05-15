%% 项目全局配置文件
% ===================== 基础参数 =====================
N = 128;                % 目标信号尺寸 N×N
N_big = N*2;
[x_big, y_big] = meshgrid(linspace(-1, 1, N_big));
dx_big = max(x_big(1,:)) - min(x_big(1,:));
dy_big = max(y_big(:,1)) - min(y_big(:,1));

% % ===================== Chirp调频率参数 =====================
% chirp_cycle_x = 16;     % x方向环数，用于生成便于显示的chirp信号
% chirp_cycle_y = 7;      % y方向环数
% c1 = chirp_cycle_x *4*4/dx_big^2;
% c2 = chirp_cycle_y *4*4/dy_big^2;
% ===================== 保存路径 =====================
save_path = fullfile(pwd, 'results');  % 结果保存目录
% 自动创建文件夹（不存在则新建）
if ~exist(save_path, 'dir')
    mkdir(save_path);
end