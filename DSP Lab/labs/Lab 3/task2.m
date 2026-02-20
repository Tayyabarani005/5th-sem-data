% Sampling information
fs = 1000;          % Sampling frequency (Hz)
Ts = 1/fs;          % Sampling period (s)
t = 0:Ts:0.25;      % Time vector

% Generate clean signal
x = sin(2*pi*50*t) + sin(2*pi*120*t);

% Add random noise with standard deviation = 2
noise_std = 2;
y = x + noise_std * randn(size(t));

plot(t, y, 'r', 'LineWidth', 1);
title('Noisy Signal: y(t) = x(t) + noise');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
