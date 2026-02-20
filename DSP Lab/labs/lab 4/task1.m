Fs = 1000;                % Sampling frequency (Hz)
t = 0:1/Fs:1;             % 1 second duration
% Frequencies to generate
freqs = [10 20 30 40 50 60];
for i = 1:length(freqs)
    f = freqs(i);
    x = sin(2*pi*f*t);
    X = fft(x);
    N = length(X);
    X_shifted = fftshift(X);
    mag = abs(X_shifted)/N;
    freq_axis = (-N/2 : N/2-1) * (Fs/N);
    figure;
    % Time Domain
    subplot(2,1,1);
    plot(t, x);
    title(['Time Domain Signal - ', num2str(f), ' Hz']);
    xlabel('Time (s)');
    ylabel('Amplitude');
    % Frequency Domain (Full Spectrum)
    subplot(2,1,2);
    plot(freq_axis, mag);
    title(['Frequency Domain (Two-Sided FFT) - ', num2str(f), ' Hz']);
    xlabel('Frequency (Hz)');
    ylabel('Magnitude');
    grid on;
end
