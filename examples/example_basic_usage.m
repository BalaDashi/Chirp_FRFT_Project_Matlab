%% 基础使用示例
% 演示如何使用main进行FRFT分析和可视化

clear; close all; clc;
addpath(genpath(pwd));

%% 1. 基础配置
config;

%% 2. 生成单分量Chirp信号
chirp_cycle_x = 16;
chirp_cycle_y = 7;
phi = 27;

f_2d = generate_signal(N, ...
    'chirp_cycle_x', chirp_cycle_x, ...
    'chirp_cycle_y', chirp_cycle_y, ...
    'phi', phi);

% 加高斯窗
f_2d = apply_gaussian_window(f_2d, 0.18);

%% 3. 计算FRFT参数（理论值）
a_opt1 = compute_frft_parameters(N, chirp_cycle_x);
a_opt2 = compute_frft_parameters(N, chirp_cycle_y);

fprintf('理论最优参数: a1=%.4f, a2=%.4f\n', a_opt1, a_opt2);

%% 4. SFRFT计算
fprintf('\n=== SFRFT ===\n');
F_sep = compute_sfrft(f_2d, a_opt1, a_opt2);
metric_sep = compute_metric(F_sep, 'topk');

%% 5. NSFRFT计算
fprintf('\n=== NSFRFT ===\n');
[F_NS, phi_est] = compute_nsfrft(f_2d, a_opt1, a_opt2);
metric_NS = compute_metric(F_NS, 'topk');

%% 6. 对比
fprintf('\n=== 对比结果 ===\n');
compare_metrics(metric_sep, metric_NS, 'topk');

%% 7. 可视化
visualize_results(f_2d, F_sep, F_NS, save_path);
fprintf('\n结果已保存到: %s\n', save_path);
