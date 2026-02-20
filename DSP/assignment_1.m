Fs = 200;     %Sampling Freq      
T = 5;        %Signal Duration      
N = Fs * T;   %Total no of samples
t = (0:N-1)/Fs;  %Time vector

x1 = 2*cos(2*pi*10*t);
x2 = 1.5*cos(2*pi*25*t+pi/4);
x3 = 1.0*cos(2*pi*40*t+pi/2);
%Composite Sinal
x = x1+x2+x3;

figure;
plot(t,x);
title("Continous Time Signal");
xlabel("Time in sec");
ylabel("Signal Magnitude");

fft_transform = fft(x);

f = (0:N-1)*(Fs/N);  % Frequency vector
fshift = (-N/2:N/2-1)*(Fs/N); % Frequency vector for shifted FFT 
Xshift = fftshift(fft_transform);  % Shift zero-frequency component to center

mag = abs(Xshift);   % Magnitude spectrum
phase = angle(Xshift);   % Phase spectrum
figure;
subplot(2,1,1);
plot(fshift,mag);
title("Magnitude Spectrum(Unnormalized)");
xlabel("Frequency (Hz)");
ylabel("|X(f)|");
grid on;

subplot(2,1,2);
plot(fshift,phase);
title("Phase Spectrum");
xlabel("Frequency (Hz)");
ylabel("Phase(radians)");
grid on;

% Normalize FFT by dividing by total number of samples
fft_normalize = fft_transform/N;
XshiftN = fftshift(fft_normalize);
magN = abs(XshiftN);
figure;
plot(fshift,magN);
title("Normalized Magnitude Spectrum");
xlabel("Frequency (Hz)");
ylabel("|X(f)|(Normalized)");
grid on;

% Detect peaks in magnitude spectrum
[peaks, locs] = findpeaks(magN, fshift, 'MinPeakHeight', 0.4); 
% Display identified frequencies
disp('Identified Frequency Peaks (Hz):');
disp(locs);







