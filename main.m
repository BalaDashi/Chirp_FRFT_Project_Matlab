%% 耦合二维Chirp + 可分/非可分2D FRFT 可视化
% 主程序：SFRFT和NSFRFT分开计算和评价
clear; close all; clc;

% 添加路径
addpath(genpath(pwd));

%% 1. 参数设置（所有参数在此统一设置）

% 1.1 基础配置
config;

% 1.2 Chirp信号参数
chirp_cycle_x = 16;     % x方向环数
chirp_cycle_y = 7;      % y方向环数
phi = 27;               % 旋转角(°)
amplitude = 1;          % 信号幅度

% 1.3 高斯窗参数
sigma_x = 0.18;         % 高斯窗标准差，Inf表示不加窗

% 1.4 双分量参数（可选）
enable_dual = false;    % 是否启用双分量
chirp_cycle_x2 = 4;     % 第二分量x方向环数
chirp_cycle_y2 = 6;     % 第二分量y方向环数
phi2 = 12;              % 第二分量旋转角
amplitude2 = 0.6;       % 第二分量幅度

% 1.5 噪声参数（可选）
enable_noise = false;   % 是否加噪
snr_db = 20;            % 信噪比(dB)

% 1.6 评价指标选择
% 可选: 'gini'(基尼系数), 'l1l2'(L1/L2稀疏度), 'topk'(Top-K能量比)
% 对于'topk'，可以在main中设置k值，默认k=1
search_metric = 'l1l2';
topk_k = 1;  % Top-K能量比中的K值

%% 2. 生成信号

% 2.1 生成主分量（不加窗）
f_2d = generate_signal(N, ...
    'chirp_cycle_x', chirp_cycle_x, ...
    'chirp_cycle_y', chirp_cycle_y, ...
    'phi', phi, ...
    'amplitude', amplitude);

% 2.2 双分量叠加（不加窗）
if enable_dual
    f_2d2 = generate_signal(N, ...
        'chirp_cycle_x', chirp_cycle_x2, ...
        'chirp_cycle_y', chirp_cycle_y2, ...
        'phi', phi2, ...
        'amplitude', amplitude2);
    f_2d = f_2d + f_2d2;
end

% 2.3 加噪（在加窗之前）
if enable_noise
    f_2d = add_noise(f_2d, snr_db);
end

% 2.4 最后加高斯窗
f_2d = apply_gaussian_window(f_2d, sigma_x);

%% 3. 计算FRFT参数
a_opt1 = compute_frft_parameters(N, chirp_cycle_x);
a_opt2 = compute_frft_parameters(N, chirp_cycle_y);

%% 4. SFRFT计算和评价
fprintf('=== SFRFT ===\n');
F_sep = compute_sfrft(f_2d, a_opt1, a_opt2);
% 对于topk指标，传递k值
if strcmp(search_metric, 'topk')
    metrics_sep = compute_metric(F_sep, search_metric, topk_k);
else
    metrics_sep = compute_metric(F_sep, search_metric);
end

%% 5. NSFRFT计算和评价
fprintf('\n=== NSFRFT ===\n');
[F_NS, phi_est] = compute_nsfrft(f_2d, a_opt1, a_opt2);
% 对于topk指标，传递k值
if strcmp(search_metric, 'topk')
    metrics_NS = compute_metric(F_NS, search_metric, topk_k);
else
    metrics_NS = compute_metric(F_NS, search_metric);
end

%% 6. 对比结果
% fprintf('\n=== 对比 ===\n');
% compare_metrics(metrics_sep, metrics_NS, search_metric);

%% 7. 可视化结果
% visualize_results(f_2d, F_sep, F_NS, save_path);

%% 8. 可选：SFRFT, NSFRFT参数评估
% eval_a1_S(f_2d, a_opt1, a_opt2, 'Metric', 'topk');
% eval_a2_S(f_2d, a_opt1, a_opt2, 'Metric', 'topk');
% eval_phi_NS(f_2d, a_opt1, a_opt2, 'Metric', 'l1l2');
% eval_a1_NS(f_2d, a_opt1, a_opt2, phi_est, 'Metric', 'topk');
% eval_a2_NS(f_2d, a_opt1, a_opt2, phi_est, 'Metric', 'topk');


%% 9. 可选：SFRFT, NSFRFT参数动画
% animate_a1_S(f_2d, a_opt1, a_opt2, 'Metric', 'topk');
% animate_a2_S(f_2d, a_opt1, a_opt2, 'Metric', 'topk');
% animate_phi_NS(f_2d, 0, 0, 'Metric', 'gini'); % a1、a2参数极度敏感，难以通过任意值找到规律
% animate_phi_NS(f_2d, a_opt1, a_opt2, 'Metric', 'topk');
% animate_a1_NS(f_2d, a_opt1, a_opt2, phi_est, 'Metric', 'topk');
% animate_a2_NS(f_2d, a_opt1, a_opt2, phi_est, 'Metric', 'topk');
