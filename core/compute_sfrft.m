function F_sep = compute_sfrft(f_2d, a_opt1, a_opt2)
    % 计算可分FRFT (SFRFT)
    % 输入:
    %   f_2d - 输入信号
    %   a_opt1, a_opt2 - FRFT阶数参数
    % 输出:
    %   F_sep - 可分FRFT结果
    
    F_sep = sFRFT2D(f_2d, a_opt1, a_opt2);
end
