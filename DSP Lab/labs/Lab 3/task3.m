% Sampling information
fs = 1000;              % Sampling frequency (Hz)
Ts = 1/fs;              % Sampling period (s)
t = 0:Ts:0.25;          % Time vector
% Generate clean signal
x = sin(2*pi*50*t) + sin(2*pi*120*t);
% Add random noise with standard deviation 2
noise_std = 2;
y = x + noise_std * randn(size(t));
% Compute the Discrete Fourier Transform (DFT)
N = 251;                % Number of FFT points
Y = fft(y, N);
pyy = Y.*conj(Y)/251;
f = fs/251*(0:127);

figure;
plot(f, pyy(1:128), 'b', 'LineWidth', 1.2);
title('Magnitude Spectrum of y(t)');
xlabel('Frequency (Hz)');
ylabel('|Y(f)|');
grid on;

