function compare_metrics(val_sep, val_NS, metric_type)
    % 对比SFRFT和NSFRFT的评价指标
    % 输入:
    %   val_sep - SFRFT指标值
    %   val_NS - NSFRFT指标值
    %   metric_type - 指标类型
    
    switch metric_type
        case 'gini'
            metric_name = '基尼系数';
            better = '越大越好';
        case 'l1l2'
            metric_name = 'L1/L2稀疏度';
            better = '越小越好';
        case 'topk'
            metric_name = 'Top-K能量比';
            better = '越大越好';
    end
    
    fprintf('SFRFT %s：%.4f\n', metric_name, val_sep);
    fprintf('NSFRFT %s：%.4f\n', metric_name, val_NS);
    
    if strcmp(metric_type, 'l1l2')
        improvement = (val_sep - val_NS) / val_sep * 100;
        if val_NS < val_sep
            fprintf('NSFRFT更优，提升%.2f%% (%s)\n', abs(improvement), better);
        else
            fprintf('SFRFT更优\n');
        end
    else
        improvement = (val_NS - val_sep) / val_sep * 100;
        if val_NS > val_sep
            fprintf('NSFRFT更优，提升%.2f%% (%s)\n', improvement, better);
        else
            fprintf('SFRFT更优\n');
        end
    end
end
