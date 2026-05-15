%% 双分量信号分析示例
% 演示如何生成和分析双分量Chirp信号

clear; close all; clc;
addpath(genpath(pwd));
config;

fprintf('========================================\n');
fprintf('    双分量信号分析示例\n');
fprintf('========================================\n\n');

%% 生成双分量信号
% 分量1: 高频，正向旋转
comp1 = struct();
comp1.chirp_cycle_x = 16;
comp1.chirp_cycle_y = 7;
comp1.phi = 30;
comp1.amplitude = 1;

% 分量2: 低频，反向旋转
comp2 = struct();
comp2.chirp_cycle_x = 4;
comp2.chirp_cycle_y = 6;
comp2.phi = -20;
comp2.amplitude = 0.6;

fprintf('分量1: cx=%d, cy=%d, phi=%d°, amp=%.1f\n', ...
    comp1.chirp_cycle_x, comp1.chirp_cycle_y, comp1.phi, comp1.amplitude);
fprintf('分量2: cx=%d, cy=%d, phi=%d°, amp=%.1f\n\n', ...
    comp2.chirp_cycle_x, comp2.chirp_cycle_y, comp2.phi, comp2.amplitude);

%% 生成信号
f1 = generate_signal(N, ...
    'chirp_cycle_x', comp1.chirp_cycle_x, ...
    'chirp_cycle_y', comp1.chirp_cycle_y, ...
    'phi', comp1.phi, ...
    'amplitude', comp1.amplitude);

f2 = generate_signal(N, ...
    'chirp_cycle_x', comp2.chirp_cycle_x, ...
    'chirp_cycle_y', comp2.chirp_cycle_y, ...
    'phi', comp2.phi, ...
    'amplitude', comp2.amplitude);

f_dual = f1 + f2;
f_dual = apply_gaussian_window(f_dual, 0.18);

%% 方法1: 使用分量1的参数
fprintf('【方法1】使用分量1的参数\n');
a1_1 = compute_frft_parameters(N, comp1.chirp_cycle_x);
a2_1 = compute_frft_parameters(N, comp1.chirp_cycle_y);

F_sep_1 = compute_sfrft(f_dual, a1_1, a2_1);
[F_NS_1, phi_est_1] = compute_nsfrft(f_dual, a1_1, a2_1);

metric_sep_1 = compute_metric(F_sep_1, 'topk');
metric_NS_1 = compute_metric(F_NS_1, 'topk');

fprintf('  参数: a1=%.4f, a2=%.4f\n', a1_1, a2_1);
fprintf('  SFRFT: %.4f, NSFRFT: %.4f\n\n', metric_sep_1, metric_NS_1);

%% 方法2: 使用分量2的参数
fprintf('【方法2】使用分量2的参数\n');
a1_2 = compute_frft_parameters(N, comp2.chirp_cycle_x);
a2_2 = compute_frft_parameters(N, comp2.chirp_cycle_y);

F_sep_2 = compute_sfrft(f_dual, a1_2, a2_2);
[F_NS_2, phi_est_2] = compute_nsfrft(f_dual, a1_2, a2_2);

metric_sep_2 = compute_metric(F_sep_2, 'topk');
metric_NS_2 = compute_metric(F_NS_2, 'topk');

fprintf('  参数: a1=%.4f, a2=%.4f\n', a1_2, a2_2);
fprintf('  SFRFT: %.4f, NSFRFT: %.4f\n\n', metric_sep_2, metric_NS_2);

%% 方法3: 盲估计（不知道参数）
fprintf('【方法3】盲估计\n');

[a1_est, a2_est, metric_est] = estimate_params_sfrft(f_dual, N, ...
    'NumPoints', 30, 'Verbose', false);

fprintf('  估计参数: a1=%.4f, a2=%.4f\n', a1_est, a2_est);
fprintf('  更接近分量1: %.1f%%\n', 100-abs(a1_est-a1_1)/a1_1*100);
fprintf('  更接近分量2: %.1f%%\n', 100-abs(a1_est-a1_2)/a1_2*100);

%% 可视化对比
figure('Name', '双分量信号分析', 'Position', [100, 100, 1200, 400]);

subplot(1, 3, 1);
imagesc(abs(f_dual));
axis image; colormap hot;
title('原始双分量信号');

subplot(1, 3, 2);
imagesc(abs(F_sep_1));
axis image; colormap hot;
title(sprintf('SFRFT(分量1参数)\nTopK=%.3f', metric_sep_1));

subplot(1, 3, 3);
imagesc(abs(F_NS_1));
axis image; colormap hot;
title(sprintf('NSFRFT(分量1参数)\nTopK=%.3f, phi=%.1f°', metric_NS_1, phi_est_1));

fprintf('\n示例完成!\n');
