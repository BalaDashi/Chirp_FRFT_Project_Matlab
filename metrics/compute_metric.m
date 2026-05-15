function metric_val = compute_metric(F, metric_type, varargin)
    % 计算单个FRFT结果的评价指标
    % 输入:
    %   F - FRFT结果
    %   metric_type - 指标类型: 'gini'/'l1l2'/'topk'
    %   varargin - 对于'topk'，可以传入k值，默认k=1
    % 输出:
    %   metric_val - 指标值
    
    switch metric_type
        case 'gini'
            metric_val = gini_coefficient(abs(F));
            metric_name = '基尼系数';
        case 'l1l2'
            metric_val = l1_l2_sparsity(abs(F));
            metric_name = 'L1/L2稀疏度';
        case 'topk'
            if ~isempty(varargin)
                k = varargin{1};
                metric_val = topk_energy_ratio(abs(F), k);
                metric_name = sprintf('Top-%d能量比', k);
            else
                metric_val = topk_energy_ratio(abs(F));
                metric_name = 'Top-K能量比';
            end
        otherwise
            error('未知的指标类型: %s', metric_type);
    end
    
    fprintf('%s：%.4f\n', metric_name, metric_val);
end
