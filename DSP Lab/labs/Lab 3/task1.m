% Sampling information
fs = 1000;          % Sampling frequency (Hz)
Ts = 1/fs;          % Sampling period (s)
t = 0:Ts:0.25;      % Time vector from 0 to 0.25 seconds

% Generate the signal
x = sin(2*pi*50*t) + sin(2*pi*120*t);

% Plot the signal
figure;
plot(t, x, 'b', 'LineWidth', 1.5);
title('Signal x(t) = sin(2\pi50t) + sin(2\pi120t)');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;
