function [F_NS, phi_est] = compute_nsfrft(f_2d, a_opt1, a_opt2, phi)
    % 计算非可分FRFT (NSFRFT)
    % 输入:
    %   f_2d - 输入信号
    %   a_opt1, a_opt2 - FRFT阶数参数
    %   phi - 旋转角(°)，若为空则自动估计
    % 输出:
    %   F_NS - 非可分FRFT结果
    %   phi_est - 使用的旋转角
    
    if nargin < 4 || isempty(phi)
        phi_est = estimate_rotation_angle(f_2d);
    else
        phi_est = phi;
    end
    
    F_NS = nsFRFT2D(f_2d, a_opt1, a_opt2, phi_est);
end
