% Sampling information
fs = 1000;              % Sampling frequency (Hz)
Ts = 1/fs;              % Sampling period (s)
t = 0:Ts:0.25;          % Time vector
% Generate clean signal
x = sin(2*pi*50*t) + sin(2*pi*120*t);
% Add random noise with standard deviation 2
noise_std = 2;
y = x + noise_std * randn(size(t));
%  Compute DFT and Power Spectral Density 
N = 251;
Y = fft(y, N);
Pyy = Y .* conj(Y) / N;     % Manual PSD
% Frequency axis for first 127 points
f = fs/N * (0:127);
% Plot full PSD 
figure;
plot(f, Pyy(1:128), 'b', 'LineWidth', 1.2);
title('Power Spectral Density of y(t)');
xlabel('Frequency (Hz)');
ylabel('Power');
grid on;
%Zoom in up to 200 Hz
figure;
plot(f(1:floor(200/(fs/N))), Pyy(1:floor(200/(fs/N))), 'r', 'LineWidth', 1.2);
title('Zoomed PSD (0–200 Hz)');
xlabel('Frequency (Hz)');
ylabel('Power');
grid on;
