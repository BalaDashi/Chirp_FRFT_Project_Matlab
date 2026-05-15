function f_noisy = add_noise(f_clean, snr_db)
    % 添加高斯白噪声
    % 输入:
    %   f_clean - 原始信号
    %   snr_db  - 信噪比(dB)
    % 输出:
    %   f_noisy - 加噪后的信号
    
    signal_power = mean(abs(f_clean(:)).^2);
    noise_power = signal_power / (10^(snr_db/10));
    noise = sqrt(noise_power/2) * (randn(size(f_clean)) + 1j*randn(size(f_clean)));
    f_noisy = f_clean + noise;
end
