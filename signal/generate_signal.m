function f_2d = generate_signal(N, varargin)
    % 生成Chirp信号 - 纯信号，不加窗
    % dx_big在函数内部计算，无需传入
    %
    % 输入:
    %   N - 信号尺寸 N×N
    %   varargin - 参数对: 'ParamName', ParamValue
    %
    % 必需参数（二选一）:
    %   'chirp_cycle_x', 'chirp_cycle_y' - x/y方向环数
    %   'c1', 'c2' - x/y方向调频率（需同时指定'UseChirpRate', true）
    %
    % 可选参数:
    %   'phi' - 旋转角(°)，默认0
    %   'amplitude' - 信号幅度，默认1
    %   'UseChirpRate' - 使用调频率而非环数，默认false
    
    % 内部计算 dx_big
    N_big = N * 2;
    x_big = linspace(-1, 1, N_big);
    dx_big = max(x_big) - min(x_big);
    
    % 解析参数
    p = inputParser;
    addParameter(p, 'chirp_cycle_x', []);
    addParameter(p, 'chirp_cycle_y', []);
    addParameter(p, 'c1', []);
    addParameter(p, 'c2', []);
    addParameter(p, 'phi', 0);
    addParameter(p, 'amplitude', 1);
    addParameter(p, 'UseChirpRate', false);
    parse(p, varargin{:});
    
    params = p.Results;
    
    % 判断输入模式并计算调频率
    if params.UseChirpRate
        % 使用调频率模式
        if isempty(params.c1) || isempty(params.c2)
            error('使用调频率模式时，必须同时指定 c1 和 c2');
        end
        c1 = params.c1;
        c2 = params.c2;
        
        % 反推环数用于验证
        chirp_cycle_x = c1 * dx_big^2 / 16;
        chirp_cycle_y = c2 * dx_big^2 / 16;
        
    else
        % 使用环数模式
        if isempty(params.chirp_cycle_x) || isempty(params.chirp_cycle_y)
            error('必须指定 chirp_cycle_x 和 chirp_cycle_y，或设置 UseChirpRate=true 并指定 c1, c2');
        end
        chirp_cycle_x = params.chirp_cycle_x;
        chirp_cycle_y = params.chirp_cycle_y;
        
        % 计算调频率
        c1 = chirp_cycle_x * 4 * 4 / dx_big^2;
        c2 = chirp_cycle_y * 4 * 4 / dx_big^2;
    end
    
    % 验证环数合理性
    max_cycles = N / 4;  % 最大1/4行点数
    min_cycles = 1;      % 最少1个环
    
    if chirp_cycle_x > max_cycles
        error('chirp_cycle_x=%.2f 过大，超过N/4=%.2f，会导致信号混叠', chirp_cycle_x, max_cycles);
    end
    if chirp_cycle_x < min_cycles
        error('chirp_cycle_x=%.2f 过小，低于%.2f，无法形成有效Chirp', chirp_cycle_x, min_cycles);
    end
    if chirp_cycle_y > max_cycles
        error('chirp_cycle_y=%.2f 过大，超过N/4=%.2f，会导致信号混叠', chirp_cycle_y, max_cycles);
    end
    if chirp_cycle_y < min_cycles
        error('chirp_cycle_y=%.2f 过小，低于%.2f，无法形成有效Chirp', chirp_cycle_y, min_cycles);
    end
    
    % 生成纯Chirp信号（不加窗）
    f_2d = generate_chirp_signal_pure(N, c1, c2, params.phi);
    f_2d = params.amplitude * f_2d;
end
