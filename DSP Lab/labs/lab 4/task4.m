start_t = 0; 
end_t = 1;
total_t = start_t : 0.001 : end_t;
N = length(total_t);
fs = 1000;
% plots
x1 = sin(2*pi*10*total_t);
x2 = sin(2*pi*20*total_t);
x3 = sin(2*pi*30*total_t);
x4 = sin(2*pi*40*total_t);
x5 = sin(2*pi*50*total_t);
x6 = sin(2*pi*60*total_t);
unwanted_noise = sin(2*pi*80*total_t)+sin(2*pi*100*total_t);

composite_signal = x1+x2+x3+x4+x5+x6;

add_noise = composite_signal + unwanted_noise;
 
% Fourier transform
y1 = fft(x1,N);
y2 = fft(x2,N);
y3 = fft(x3,N);
y4 = fft(x4,N);
y5 = fft(x5,N);
y6 = fft(x6,N);
 
unwanted_fft = fft(unwanted_noise,N);

fourier_composite_signal = y1+y2+y3+y4+y5+y6;

add_noise_fft = fourier_composite_signal + unwanted_fft;
 
f = fs/N * (0:N/2);
 
subplot(2,2,1);
plot(total_t,unwanted_noise);
xlabel("Time(t)");
ylabel("Amplitude");
title("Unwanted noise signal");
grid on;
 
 
subplot(2,2,2);
plot(f,abs(unwanted_fft(1:N/2+1)));
xlabel("Time(t)");
ylabel("Amplitude");
title("Frequence response of Noise signal");
grid on;
xlim([0 200]);
 
subplot(2,2,3);
plot(total_t,add_noise);
xlabel("Time(t)");
ylabel("Amplitude");
title("Noisy composite signal");
grid on;
 
 
subplot(2,2,4);
plot(f,abs(add_noise_fft(1:N/2+1)));
xlabel("Time(t)");
ylabel("Amplitude");
title("Frequence response:noisy composite signal");
grid on;
xlim([0 200]);
 

 
