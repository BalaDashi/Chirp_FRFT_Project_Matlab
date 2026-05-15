function [opt_a1, opt_val] = eval_a1_NS(f_2d, a_opt1, a_opt2, phi, varargin)
    % 评估NSFRFT在不同a1下的稀疏度
    % 输入:
    %   f_2d, a_opt1, a_opt2, phi - 信号和FRFT参数
    %   varargin - 可选参数:
    %       'scale_min' - 搜索范围最小倍数，默认0.8
    %       'scale_max' - 搜索范围最大倍数，默认1.2
    %       'num_points' - 检索点数，默认201
    %       'Metric' - 评价指标，'gini'/'l1l2'/'topk'，默认'topk'
    % 输出:
    %   opt_a1 - 最优a1值
    %   opt_val - 对应的最优指标值
    
    % 解析参数
    p = inputParser;
    addParameter(p, 'scale_min', 0.8);
    addParameter(p, 'scale_max', 1.2);
    addParameter(p, 'num_points', 201);
    addParameter(p, 'Metric', 'topk', @(x) ismember(x, {'gini', 'l1l2', 'topk'}));
    parse(p, varargin{:});
    
    scale_min = p.Results.scale_min;
    scale_max = p.Results.scale_max;
    num_points = p.Results.num_points;
    metric = p.Results.Metric;
    
    a1_test = linspace(scale_min, scale_max, num_points) * a_opt1;
    metric_test = zeros(size(a1_test));
    
    % 根据指标类型设置标签
    switch metric
        case 'gini'
            ylabel_str = '基尼系数';
            title_str = sprintf('非可分FRFT阶数a1检索 (基尼系数, %d点)', num_points);
            color = 'g-';
        case 'l1l2'
            ylabel_str = 'L1/L2稀疏度';
            title_str = sprintf('非可分FRFT阶数a1检索 (L1/L2, %d点)', num_points);
            color = 'b-';
        case 'topk'
            ylabel_str = 'Top-K能量占比';
            title_str = sprintf('非可分FRFT阶数a1检索 (Top-K, %d点)', num_points);
            color = 'r-';
    end
    
    fprintf('正在进行阶数a1检索 %.2f~%.2f (%s, %d点)...\n', scale_min*a_opt1, scale_max*a_opt1, ylabel_str, num_points);
    for i = 1:length(a1_test)
        F_NS_test = nsFRFT2D(f_2d, a1_test(i), a_opt2, phi);
        metric_test(i) = compute_metric(abs(F_NS_test), metric);
    end
    
    figure('Name', '阶数a1检索结果');
    plot(a1_test, metric_test, color, 'LineWidth', 1.5);
    xlabel('a_1 参数');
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
    opt_a1 = a1_test(opt_idx);
    
    hold on;
    plot(opt_a1, opt_val, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
    hold off;
    fprintf('最优a1: %.4f, %s %s=%.4f\n', opt_a1, opt_str, ylabel_str, opt_val);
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
