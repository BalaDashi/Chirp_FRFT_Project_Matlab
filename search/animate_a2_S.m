function animate_a2_S(f_2d, a_opt1, a_opt2, varargin)
    % 动画展示SFRFT在不同a2下的稀疏度变化，支持交互查看
    % 输入:
    %   f_2d, a_opt1, a_opt2 - 信号和FRFT参数
    %   varargin - 可选: 'Metric', 'gini'/'l1l2'/'topk' (默认'topk')
    %
    %   交互功能：动画结束后，在右图点击任意位置，左图会显示对应的FRFT结果
    %   注意: SFRFT只有a1和a2参数，没有phi参数
    
    % 解析参数
    p = inputParser;
    addParameter(p, 'Metric', 'topk', @(x) ismember(x, {'gini', 'l1l2', 'topk'}));
    parse(p, varargin{:});
    metric = p.Results.Metric;
    
    scale_min = 0.8;
    scale_max = 1.2;
    num_points = 201;
    a2_test = linspace(scale_min, scale_max, num_points) * a_opt2;
    metric_test = zeros(size(a2_test));
    
    % 预计算所有FRFT结果（用于交互）
    F_S_all = cell(size(a2_test));
    
    % 根据指标类型设置标签
    switch metric
        case 'gini'
            ylabel_str = '基尼系数 G';
            title_str = '基尼系数随a2变化曲线';
        case 'l1l2'
            ylabel_str = 'L1/L2稀疏度';
            title_str = 'L1/L2稀疏度随a2变化曲线';
        case 'topk'
            ylabel_str = 'Top-K能量占比';
            title_str = 'Top-K能量占比随a2变化曲线';
    end
    
    % 动画初始化
    fig = figure('Position', [100, 100, 1000, 400], 'Name', '参数检索动画');
    
    % 子图1：FRFT结果图像
    subplot(1, 2, 1);
    h_img = imagesc(zeros(size(f_2d)));
    axis image; colormap hot;
    axis off; box off;
    set(gca, 'LooseInset', [0 0 0 0]);
    title('当前a2对应的sFRFT2D结果', 'FontSize', 12);
    
    % 子图2：评价指标曲线
    subplot(1, 2, 2);
    h_plot = plot(a2_test, metric_test, 'b-', 'LineWidth', 1.5);
    xlabel('a_2 参数');
    ylabel(ylabel_str);
    xlim([min(a2_test) * 0.99, max(a2_test) * 1.01]);
    grid on;
    title(title_str, 'FontSize', 12);
    hold on;
    h_point = plot(a2_test(1), 0, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
    
    fprintf('开始动画演示 (%s)...\n', ylabel_str);
    for i = 1:length(a2_test)
        a2_temp = a2_test(i);
        F_S_test = sFRFT2D(f_2d, a_opt1, a2_temp);
        F_S_all{i} = F_S_test;  % 保存结果
        metric_test(i) = compute_metric(abs(F_S_test), metric);
        
        % 更新图像
        set(h_img, 'CData', abs(F_S_test));
        subplot(1, 2, 1);
        title(sprintf('a2 = %.4f\n%s = %.4f', a2_temp, strrep(ylabel_str, ' ', ''), metric_test(i)), 'FontSize', 11);
        
        % 更新曲线
        set(h_plot, 'YData', metric_test);
        set(h_point, 'XData', a2_temp, 'YData', metric_test(i));
        
        pause(0.2);
        drawnow;
    end
    
    % 根据指标类型找最优值（l1l2最小，其他最大）
    if strcmp(metric, 'l1l2')
        [opt_val, opt_idx] = min(metric_test);  % L1/L2取最小
        opt_str = '最小值';
    else
        [opt_val, opt_idx] = max(metric_test);  % 其他取最大
        opt_str = '最大值';
    end
    fprintf('动画演示完成，最优a2: %.4f, %s %s=%.4f\n', a2_test(opt_idx), opt_str, ylabel_str, opt_val);
    
    % 交互模式循环
    while true
        fprintf('\n=== 交互模式 ===\n');
        fprintf('在右图点击任意位置，左图将显示对应的FRFT结果\n');
        fprintf('按 Enter 键退出交互模式，按 r 键重新进入交互模式\n\n');
        
        % 设置点击回调
        set(fig, 'WindowButtonDownFcn', @(src, event) onClick(src, event, a2_test, metric_test, F_S_all, h_img, h_point, ylabel_str));
        
        % 等待用户输入
        user_input = input('按 Enter 退出，或输入 r 重新进入交互模式: ', 's');
        
        if strcmpi(user_input, 'r')
            % 重新进入交互模式，继续循环
            continue;
        else
            % 退出交互模式
            break;
        end
    end
    
    hold off;
    set(fig, 'WindowButtonDownFcn', '');  % 清除回调
    fprintf('交互模式结束\n');
end

function onClick(fig, ~, a2_test, metric_test, F_S_all, h_img, h_point, ylabel_str)
    % 获取当前点击位置
    current_ax = gca;
    subplot(1, 2, 2);  % 确保在右图
    click_ax = gca;
    if current_ax ~= click_ax
        return;  % 如果不是在右图点击，忽略
    end
    
    cp = get(click_ax, 'CurrentPoint');
    x_click = cp(1, 1);
    
    % 找到最近的a2值
    [~, idx] = min(abs(a2_test - x_click));
    idx = max(1, min(idx, length(a2_test)));  % 确保索引在范围内
    
    a2_selected = a2_test(idx);
    metric_val = metric_test(idx);
    F_selected = F_S_all{idx};
    
    % 更新左图
    subplot(1, 2, 1);
    set(h_img, 'CData', abs(F_selected));
    title(sprintf('a2 = %.4f\n%s = %.4f', a2_selected, strrep(ylabel_str, ' ', ''), metric_val), 'FontSize', 11);
    
    % 更新红点位置
    subplot(1, 2, 2);
    set(h_point, 'XData', a2_selected, 'YData', metric_val);
    
    drawnow;
    fprintf('选中 a2 = %.4f, %s = %.4f\n', a2_selected, ylabel_str, metric_val);
end

function value = compute_metric(F_abs, metric)
    % 根据指标类型计算评价指标
    switch metric
        case 'gini'
            value = gini_coefficient(F_abs);
        case 'l1l2'
            value = l1_l2_sparsity(F_abs);
        case 'topk'
            value = topk_energy_ratio(F_abs);
    end
end
