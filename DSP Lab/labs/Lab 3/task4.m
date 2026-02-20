% Sampling information
fs = 1000;              % Sampling frequency (Hz)
Ts = 1/fs;              % Sampling period (s)
t = 0:Ts:0.25;          % Time vector
% Generate clean signal
x = sin(2*pi*50*t) + sin(2*pi*120*t);
% Add random noise with standard deviation 2
noise_std = 2;
y = x + noise_std * randn(size(t));
% Compute DFT
N = 251;                % FFT length
Y = fft(y, N);
% Compute Power Spectral Density using the complex conjugate
Pyy = Y .* conj(Y) / N;   % Power at each frequency bin
% Frequency axis for first 127 points (half spectrum)
f = fs/N * (0:127);
% Plot the one-sided Power Spectral Density
figure;
plot(f, Pyy(1:128), 'b', 'LineWidth', 1.2);
title('Power Spectral Density of y(t)');
xlabel('Frequency (Hz)');
ylabel('Power');
grid on;
