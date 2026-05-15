function Faf = frft(f, a)
% Computes the fast FRFT following the algorithm of 
% [H.M. Ozaktas, M.A. Kutay, and G. Bozdagi.
% Digital computation of the fractional Fourier transform.
% IEEE Trans. Sig. Proc., 44:2141--2150, 1996. DOI:10.1109/78.536672]


% The fast Fractional Fourier Transform
% input: f = samples of the signal
%        a = fractional power
% output: Faf = fast Fractional Fourier transform

error(nargchk(2, 2, nargin));% 强制输入必须是2个参数：信号f、阶次a

f = f(:);
N = length(f);% 信号长度N
shft = rem((0:N-1)+fix(N/2),N)+1;% fftshift索引（将0频移到信号中心）
sN = sqrt(N);% FFT归一化系数
a = mod(a,4);% FRFT周期为4，a和a+4结果完全一致，直接取模简化计算

% do special cases
if (a==0), Faf = f; return; end;
if (a==2), Faf = flipud(f); return; end;
if (a==1), Faf(shft,1) = fft(f(shft))/sN; return; end 
if (a==3), Faf(shft,1) = ifft(f(shft))*sN; return; end

% reduce to interval 0.5 < a < 1.5
if (a>2.0), a = a-2; f = flipud(f); end % a>2：减2+信号翻转
if (a>1.5), a = a-1; f(shft,1) = fft(f(shft))/sN; end % a>1.5：减1+做FFT
if (a<0.5), a = a+1; f(shft,1) = ifft(f(shft))*sN; end % a<0.5：加1+做IFFT

% the general case for 0.5 < a < 1.5
alpha = a*pi/2;  % 分数阶对应旋转角（FRFT的物理意义：时频平面旋转）
tana2 = tan(alpha/2);
sina = sin(alpha);
f = [zeros(N-1,1) ; interp(f) ; zeros(N-1,1)]; % 信号插值（连续域近似）补零

% 1. Chirp预乘法：乘以第一个线性调频信号
chrp = exp(-i*pi/N*tana2/4*(-2*N+2:2*N-2)'.^2);
f = chrp.*f;

% 2. Chirp卷积：用FFT快速卷积第二个Chirp信号
c = pi/N/sina/4;
Faf = fconv(exp(i*c*(-(4*N-4):4*N-4)'.^2),f);
Faf = Faf(4*N-3:8*N-7)*sqrt(c/pi);

% 3. Chirp后乘法：再次乘以第一个Chirp信号
Faf = chrp.*Faf;

% 归一化并截取结果
Faf = exp(-i*(1-a)*pi/4)*Faf(N:2:end-N+1);

%%%%%%%%%%%%%%%%%%%%%%%%%
function xint=interp(x)
% sinc interpolation

N = length(x);
y = zeros(2*N-1,1);
y(1:2:2*N-1) = x;
xint = fconv(y(1:2*N-1), sinc([-(2*N-3):(2*N-3)]'/2));
xint = xint(2*N-2:end-2*N+3);

%%%%%%%%%%%%%%%%%%%%%%%%%
function z = fconv(x,y)
% convolution by fft

N = length([x(:);y(:)])-1;
P = 2^nextpow2(N);
z = ifft( fft(x,P) .* fft(y,P));
z = z(1:N);