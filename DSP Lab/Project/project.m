%Load the sounds
[x1, fs] = audioread('Tayyaba.wav');
[x2, fs] = audioread('Lubaba.wav');
[x3, fs] = audioread('Hamza.wav');
%Sounds
sound(x1, fs); 
pause(length(x1)/fs);
sound(x2, fs); 
pause(length(x2)/fs);
sound(x3, fs);
% Convert to mono if stereo
if size(x1,2) > 1
    x1 = mean(x1, 2);
end
if size(x2,2) > 1
    x2 = mean(x2, 2);
end
if size(x3,2) > 1
    x3 = mean(x3, 2);
end
% Spectrum of original sound signals
figure;
N1 = length(x1);
f1 = (-N1/2:N1/2-1)*(fs/N1);
X1 = fftshift(abs(fft(x1))/N1);
X1_dBm = 10*log10(X1.^2*1000 + eps);

subplot(3,1,1)
plot(f1, X1_dBm);
xlim([-4000 4000])
title('Spectrum of Tayyaba');
xlabel('Frequency (Hz)');
ylabel('Magnitude (dBm)');
grid on;

N2 = length(x2);
f2 = (-N2/2:N2/2-1)*(fs/N2);
X2 = fftshift(abs(fft(x2))/N2);
X2_dBm = 10*log10(X2.^2*1000 + eps);

subplot(3,1,2)
plot(f2, X2_dBm);
xlim([-4000 4000])
title('Spectrum of Lubaba');
xlabel('Frequency (Hz)');
ylabel('Magnitude (dBm)');
grid on;

N3 = length(x3);
f3 = (-N3/2:N3/2-1)*(fs/N3);
X3 = fftshift(abs(fft(x3))/N3);
X3_dBm = 10*log10(X3.^2*1000 + eps);

subplot(3,1,3)
plot(f3, X3_dBm);
xlim([-4000 4000])
title('Spectrum of Hamza');
xlabel('Frequency (Hz)');
ylabel('Magnitude (dBm)');
grid on;
% Spectrum using dsp Spectrum Analyzer
spec = dsp.SpectrumAnalyzer('SampleRate', fs, 'Name', 'Spectrum of Tayyaba');
spec(x1); 
pause(2);

spec = dsp.SpectrumAnalyzer('SampleRate', fs, 'Name', 'Spectrum of Lubaba');
spec(x2); 
pause(2);

spec = dsp.SpectrumAnalyzer('SampleRate', fs, 'Name', 'Spectrum of Hamza');
spec(x3);

% Passing through Low pass filter
lpf = designfilt('lowpassfir', ...
    'PassbandFrequency',4000, ...
    'StopbandFrequency',4500, ...
    'SampleRate',fs);

x1_lpf = filter(lpf, x1);
x2_lpf = filter(lpf, x2);
x3_lpf = filter(lpf, x3);

% Sound after LPF
sound(x1_lpf, fs); 
pause(length(x1_lpf)/fs);
sound(x2_lpf, fs); 
pause(length(x2_lpf)/fs);
sound(x3_lpf, fs); 
pause(length(x3_lpf)/fs);

% Spectrum after LPF
figure;
N1 = length(x1_lpf);
f1 = (-N1/2:N1/2-1)*(fs/N1);
X1 = fftshift(abs(fft(x1_lpf))/N1);
X1_dBm = 10*log10(X1.^2*1000 + eps);

subplot(3,1,1)
plot(f1, X1_dBm);
xlim([-4000 4000])
title('Spectrum of Tayyaba after LPF');
xlabel('Frequency (Hz)');
ylabel('Magnitude (dBm)');
grid on;

N2 = length(x2_lpf);
f2 = (-N2/2:N2/2-1)*(fs/N2);
X2 = fftshift(abs(fft(x2_lpf))/N2);
X2_dBm = 10*log10(X2.^2*1000 + eps);

subplot(3,1,2)
plot(f2, X2_dBm);
xlim([-4000 4000])
title('Spectrum of Lubaba after LPF');
xlabel('Frequency (Hz)');
ylabel('Magnitude (dBm)');
grid on;

N3 = length(x3_lpf);
f3 = (-N3/2:N3/2-1)*(fs/N3);
X3 = fftshift(abs(fft(x3_lpf))/N3);
X3_dBm = 10*log10(X3.^2*1000 + eps);

subplot(3,1,3)
plot(f3, X3_dBm);
xlim([-4000 4000])
title('Spectrum of Hamza after LPF');
xlabel('Frequency (Hz)');
ylabel('Magnitude (dBm)');
grid on;

% Modulate signals passes throgh LPF
Lmax = max([length(x1_lpf), length(x2_lpf), length(x3_lpf)]);
x1_pad = [x1_lpf; zeros(Lmax - length(x1_lpf),1)];
x2_pad = [x2_lpf; zeros(Lmax - length(x2_lpf),1)];
x3_pad = [x3_lpf; zeros(Lmax - length(x3_lpf),1)];
fc1 = 4000; 
fc2 = 8000; 
fc3 = 12000;
t = (0:Lmax-1)'/fs;

s1 = x1_pad .* cos(2*pi*fc1*t);
s2 = x2_pad .* cos(2*pi*fc2*t);
s3 = x3_pad .* cos(2*pi*fc3*t);

% Spectrum after modulation
figure;
N1 = length(s1);
f1 = (-N1/2:N1/2-1)*(fs/N1);
S1 = fftshift(abs(fft(s1))/N1);
S1_dBm = 10*log10(S1.^2*1000 + eps);
subplot(3,1,1)
plot(f1, S1_dBm);
xlim([-5000 5000])
title('Spectrum of Tayyaba after Modulation');
xlabel('Frequency (Hz)'); 
ylabel('Magnitude (dBm)'); 
grid on;

N2 = length(s2);
f2 = (-N2/2:N2/2-1)*(fs/N2);
S2 = fftshift(abs(fft(s2))/N2);
S2_dBm = 10*log10(S2.^2*1000 + eps);
subplot(3,1,2)
plot(f2, S2_dBm);
xlim([-5000 5000])
title('Spectrum of Lubaba after Modulation');
xlabel('Frequency (Hz)'); 
ylabel('Magnitude (dBm)'); 
grid on;

N3 = length(s3);
f3 = (-N3/2:N3/2-1)*(fs/N3);
S3 = fftshift(abs(fft(s3))/N3);
S3_dBm = 10*log10(S3.^2*1000 + eps);
subplot(3,1,3)
plot(f3, S3_dBm);
xlim([-5000 5000])
title('Spectrum of Hamza after Modulation');
xlabel('Frequency (Hz)'); ylabel('Magnitude (dBm)'); grid on;

%  Multiplexing of sigals
multiplexed_signal = s1 + s2 + s3;
%Spectrum of multiplexed signal
N = length(multiplexed_signal);
f = (-N/2:N/2-1)*(fs/N);
TX = fftshift(abs(fft(multiplexed_signal))/N);
TX_dBm = 10*log10(TX.^2*1000 + eps);

figure;
plot(f, TX_dBm);
xlim([-8000 8000])
title('Spectrum of Multiplexed Signal');
xlabel('Frequency (Hz)');
ylabel('Magnitude (dBm)'); 
grid on;

% Add noise to multiplexed signla
rx_signal = awgn(multiplexed_signal,30, 'measured');
%Spectrum of multiplexed signal with noise added to it.
N = length(rx_signal);
f = (-N/2:N/2-1)*(fs/N);
RX = fftshift(abs(fft(rx_signal))/N);
RX_dBm = 10*log10(RX.^2*1000 + eps);

figure;
plot(f, RX_dBm);
title('Spectrum of Received Signal (with Noise)');
xlabel('Frequency (Hz)'); ylabel('Magnitude (dBm)'); grid on;

% Bandpass filters
bpf1 = designfilt('bandpassfir','FilterOrder',200,'CutoffFrequency1',fc1-500,'CutoffFrequency2',fc1+500,'SampleRate',fs);
bpf2 = designfilt('bandpassfir','FilterOrder',200,'CutoffFrequency1',fc2-500,'CutoffFrequency2',fc2+500,'SampleRate',fs);
bpf3 = designfilt('bandpassfir','FilterOrder',200,'CutoffFrequency1',fc3-500,'CutoffFrequency2',fc3+500,'SampleRate',fs);

r1 = filter(bpf1, rx_signal);   
r2 = filter(bpf2, rx_signal);   
r3 = filter(bpf3, rx_signal);  

% Spectrum of band pass filter

figure;
N = length(r1); f = (-N/2:N/2-1)*(fs/N);
X1 = fftshift(abs(fft(r1))/N); X1_dBm = 10*log10(X1.^2*1000 + eps);
X2 = fftshift(abs(fft(r2))/N); X2_dBm = 10*log10(X2.^2*1000 + eps);
X3 = fftshift(abs(fft(r3))/N); X3_dBm = 10*log10(X3.^2*1000 + eps);

subplot(3,1,1);
plot(f, X1_dBm);
grid on;
title('Signal 1 after passing through BPF'); 
xlabel('Hz');
ylabel('dBm');

subplot(3,1,2);
plot(f, X2_dBm);
grid on;
title('Signal 1 after passing through BPF');
xlabel('Hz');
ylabel('dBm');

subplot(3,1,3);
plot(f, X3_dBm); 
grid on;
title('Signal 1 after passing through BPF');
xlabel('Hz');
ylabel('dBm');


%Demodulate it

t1 = (0:length(r1)-1)'/fs;
t2 = (0:length(r2)-1)'/fs;
t3 = (0:length(r3)-1)'/fs;

r1_base = r1 .* cos(2*pi*fc1*t1);
r2_base = r2 .* cos(2*pi*fc2*t2);
r3_base = r3 .* cos(2*pi*fc3*t3);

%Spectrum of demodulatd signal

figure;
N = length(r1_base); f = (-N/2:N/2-1)*(fs/N);
X1 = fftshift(abs(fft(r1_base))/N); X1_dBm = 10*log10(X1.^2*1000 + eps);
X2 = fftshift(abs(fft(r2_base))/N); X2_dBm = 10*log10(X2.^2*1000 + eps);
X3 = fftshift(abs(fft(r3_base))/N); X3_dBm = 10*log10(X3.^2*1000 + eps);

subplot(3,1,1); 
plot(f, X1_dBm); 
grid on;
title('Signal 1 after demodulation'); 
xlabel('Hz');
ylabel('dBm');

subplot(3,1,2); 
plot(f, X2_dBm); 
grid on;
title('Signal 2 after demodulation');
xlabel('Hz');
ylabel('dBm');

subplot(3,1,3); 
plot(f, X3_dBm);
grid on;
title('Signal 3 after demodulation'); 
xlabel('Hz'); 
ylabel('dBm');


% pass through lpf
rec1 = filter(lpf, r1_base);
rec2 = filter(lpf, r2_base);
rec3 = filter(lpf, r3_base);

%spectrum after demodulation

figure;
N = length(rec1); f = (-N/2:N/2-1)*(fs/N);
X1 = fftshift(abs(fft(rec1))/N); X1_dBm = 10*log10(X1.^2*1000 + eps);
X2 = fftshift(abs(fft(rec2))/N); X2_dBm = 10*log10(X2.^2*1000 + eps);
X3 = fftshift(abs(fft(rec3))/N); X3_dBm = 10*log10(X3.^2*1000 + eps);

subplot(3,1,1); plot(f, X1_dBm);
xlim([-4000 4000])
grid on;
title('Signal 1');
xlabel('Hz');
ylabel('dBm');

subplot(3,1,2);
plot(f, X2_dBm);
xlim([-4000 4000])
grid on;
title('Signal 2');
xlabel('Hz'); 
ylabel('dBm');

subplot(3,1,3);
plot(f, X3_dBm);
xlim([-4000 4000])
grid on;
title('Signal 3');
xlabel('Hz');
ylabel('dBm');


% Listen recovered signals
sound(rec1, fs); pause(length(rec1)/fs);
sound(rec2, fs); pause(length(rec2)/fs);
sound(rec3, fs);


