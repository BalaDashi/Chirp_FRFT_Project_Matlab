function eval_phi_NS(f_2d, a_opt1, a_opt2, varargin)
    % 评估NSFRFT在不同phi下的稀疏度
    % 输入:
    %   f_2d, a_opt1, a_opt2 - 信号和FRFT参数
    %   varargin - 可选参数:
    %       'phi_min' - 起始角度，默认0
    %       'phi_max' - 终止角度，默认179
    %       'num_points' - 检索点数，默认360
    %       'Metric' - 评价指标，'gini'/'l1l2'/'topk'，默认'topk'
    %
    %   注意: NSFRFT有phi参数，SFRFT没有phi参数

    % 解析参数
    p = inputParser;
    addParameter(p, 'phi_min', 0);
    addParameter(p, 'phi_max', 179);
    addParameter(p, 'num_points', 360);
    addParameter(p, 'Metric', 'topk', @(x) ismember(x, {'gini', 'l1l2', 'topk'}));
    parse(p, varargin{:});

    phi_min = p.Results.phi_min;
    phi_max = p.Results.phi_max;
    num_points = p.Results.num_points;
    metric = p.Results.Metric;

    phi_test = linspace(phi_min, phi_max, num_points);
    metric_test = zeros(size(phi_test));

    % 根据指标类型设置标签
    switch metric
        case 'gini'
            ylabel_str = '基尼系数';
            title_str = sprintf('NSFRFT角度检索 (基尼系数, %d点)', num_points);
        case 'l1l2'
            ylabel_str = 'L1/L2稀疏度';
            title_str = sprintf('NSFRFT角度检索 (L1/L2, %d点)', num_points);
        case 'topk'
            ylabel_str = 'Top-K能量占比';
            title_str = sprintf('NSFRFT角度检索 (Top-K, %d点)', num_points);
    end

    fprintf('正在进行NSFRFT角度检索 %d°~%d° (%s, %d点)...\n', phi_min, phi_max, ylabel_str, num_points);
    for i = 1:length(phi_test)
        F_NS_test = nsFRFT2D(f_2d, a_opt1, a_opt2, phi_test(i));
        metric_test(i) = compute_metric(abs(F_NS_test), metric);
    end

    figure('Name', 'NSFRFT角度检索结果');
    plot(phi_test, metric_test, 'b-', 'LineWidth', 1.5);
    xlabel('旋转角度 (°)');
    ylabel(ylabel_str);
    title(title_str);
    grid on;

    % 根据指标类型找最优值（l1l2最小，其他最大）
    if strcmp(metric, 'l1l2')
        [opt_val, opt_idx] = min(metric_test);  % L1/L2取最小
        opt_str = '最小值';
    else
        [opt_val, opt_idx] = max(metric_test);  % 其他取最大
        opt_str = '最大值';
    end

    hold on;
    plot(phi_test(opt_idx), opt_val, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
    hold off;
    fprintf('最优角度: %.2f°, %s %s=%.4f\n', phi_test(opt_idx), opt_str, ylabel_str, opt_val);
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
