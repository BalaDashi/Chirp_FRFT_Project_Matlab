function phi_opt = estimate_rotation_angle(f)
    % 自适应旋转角选择准则
    % 能量加权协方差矩阵求解信号主方向
    % 输入：f  - 二维信号
    % 输出：phi_opt - 最优旋转角度（°）
    [M, N] = size(f);
    [X, Y] = meshgrid(1:N, 1:M);   % 坐标网格
    energy = abs(f).^2;            % 信号能量作为权重
    energy(energy < max(energy(:))*0.01) = 0; % （可选）幅值过小的点直接删除
    total_e = sum(energy(:));      
    if total_e == 0
        phi_opt = 0;
        return;
    end
    % 能量加权中心矩
    mx = sum(X(:).*energy(:)) / total_e;
    my = sum(Y(:).*energy(:)) / total_e;
    % 协方差矩阵
    cov_xx = sum( (X(:)-mx).^2 .* energy(:) ) / total_e;
    cov_yy = sum( (Y(:)-my).^2 .* energy(:) ) / total_e;
    cov_xy = sum( (X(:)-mx).*(Y(:)-my) .* energy(:) ) / total_e;
    % 最优旋转角公式
    phi_opt = rad2deg( 0.5 * atan2(2*cov_xy, cov_xx - cov_yy) );
    % 保证角度在 -90..90
    if phi_opt < -90, phi_opt = phi_opt + 180; end
    if phi_opt > 90,  phi_opt = phi_opt - 180; end
end