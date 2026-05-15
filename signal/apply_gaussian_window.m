function f_windowed = apply_gaussian_window(f_2d, sigma_x)
    % 对信号应用高斯窗
    % 输入:
    %   f_2d    - 输入信号
    %   sigma_x - 高斯窗标准差，Inf表示不加窗
    % 输出:
    %   f_windowed - 加窗后的信号
    
    if isinf(sigma_x)
        % 不加窗
        f_windowed = f_2d;
    else
        % 生成高斯窗
        N = size(f_2d, 1);
        [x, y] = meshgrid(linspace(-1/2, 1/2-1/N, N), linspace(-1/2, 1/2-1/N, N));
        gauss_window = exp(-(x.^2/(2*sigma_x^2) + y.^2/(2*sigma_x^2)));
        f_windowed = f_2d .* gauss_window;
    end
end
