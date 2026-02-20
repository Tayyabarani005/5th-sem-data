Fs = 1000;
t = 0:1/Fs:1;
N = length(t);
f_axis = (-N/2:N/2-1)*(Fs/N);

% Noise signal
noise = 0.5*sin(2*pi*80*t) + 0.7*sin(2*pi*100*t);

% FFT function
fft_full = @(x) abs(fftshift(fft(x)));

% FFT of noise only
noise_fft = fft_full(noise);

% Plot Noise Only
figure;
subplot(2,1,1);
plot(t, noise);
title('Noise Signal (80Hz & 100Hz)');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(2,1,2);
plot(f_axis, noise_fft);
title('Noise Spectrum');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
