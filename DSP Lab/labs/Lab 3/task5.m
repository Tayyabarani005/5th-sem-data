% Sampling information
fs = 1000;              % Sampling frequency (Hz)
Ts = 1/fs;              % Sampling period (s)
t = 0:Ts:0.25;          % Time vector
% Generate clean signal
x = sin(2*pi*50*t) + sin(2*pi*120*t);
% Add random noise with standard deviation 2
noise_std = 2;
y = x + noise_std * randn(size(t));
%  (1) Manual Power Spectral Density 
N = 251;                % FFT length
Y = fft(y, N);          % DFT of signal
Pyy = Y .* conj(Y) / N; % Manual PSD
% Frequency axis for half spectrum (first 127 points)
f_manual = fs / N * (0:127);
%  (2) Using MATLAB's periodogram()
[Py, f_per] = periodogram(y, [], N, fs);
% (3) Plot both results for comparison 
figure;
% Manual PSD
subplot(2,1,1);
plot(f_manual, Pyy(1:128), 'b', 'LineWidth', 1.2);
title('Manual Power Spectral Density (Using FFT)');
xlabel('Frequency (Hz)');
ylabel('Power');
grid on;
% Built-in Periodogram
subplot(2,1,2);
plot(f_per, Py, 'r', 'LineWidth', 1.2);
title('Power Spectral Density (Using periodogram Function)');
xlabel('Frequency (Hz)');
ylabel('Power');
grid on;
