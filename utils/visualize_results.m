function visualize_results(f_2d, F_sep, F_NS, save_path)
% 2024b专用 | 弹窗看图 | 3张独立图 | 无白边无坐标 | 零报错

%% 1. 原始Chirp信号
figure;
imagesc(abs(f_2d)); 
axis image; colormap hot;
axis off; box off;
set(gca, 'LooseInset', [0 0 0 0]);
% 2024b 最简导出（无冲突参数）
exportgraphics(gcf, fullfile(save_path, 'Chirp_original.png'), 'Resolution', 300);

%% 2. 可分离FRFT结果
figure;
imagesc(abs(F_sep));
axis image; colormap hot;
axis off; box off;
set(gca, 'LooseInset', [0 0 0 0]);
exportgraphics(gcf, fullfile(save_path, 'SFRFT_result.png'), 'Resolution', 300);

%% 3. 非可分离FRFT结果
figure;
imagesc(abs(F_NS));
axis image; colormap hot;
axis off; box off;
set(gca, 'LooseInset', [0 0 0 0]);
exportgraphics(gcf, fullfile(save_path, 'NSFRFT_result.png'), 'Resolution', 300);

%% 4. 合并对比图（可选）
figure('Position', [100,100,1200,400]);
subplot(1,3,1); imagesc(abs(f_2d)); axis image; colormap hot; axis off;
subplot(1,3,2); imagesc(abs(F_sep)); axis image; colormap hot; axis off;
subplot(1,3,3); imagesc(abs(F_NS)); axis image; colormap hot; axis off;
exportgraphics(gcf, fullfile(save_path, 'FRFT_comparison.png'), 'Resolution', 300);
end