Fs = 1000;                    % Sampling frequency
t = 0:1/Fs:1;                 % 1 second duration
freqs = [10 20 30 40 50 60];
composite = zeros(size(t));
for i = 1:length(freqs)
    composite = composite + sin(2*pi*freqs(i)*t);
end
figure;
subplot(2,1,1);
plot(t, composite, 'LineWidth', 1.2);
title('Time Domain of Composite Signal (10–60 Hz)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
% ----- FREQUENCY DOMAIN USING FFT (Two-Sided) -----
N = length(composite);
X = fft(composite);
X_shifted = fftshift(X);      % Center zero frequency
mag = abs(X_shifted)/N;
freq_axis = (-N/2 : N/2-1) * (Fs/N);
subplot(2,1,2);
stem(freq_axis, mag);
title('Frequency Domain of Composite Signal (Two-Sided FFT)');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
grid on;
xlim([-100 100]);   % Show useful range only
