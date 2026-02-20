Fs = 100000;
t = 0:1/Fs:0.2;       
N = length(t);
mod_index = 0.8;
Am = 10;
fm = 200;
fc = 2000;
message = Am*cos(2*pi*fm*t);
Ac = Am/mod_index;
carrier = Ac*cos(2*pi*fc*t);
modulated   = ammod(message, fc, Fs, 0, Ac);
demodulated = amdemod(modulated, fc, Fs, 0, Ac);
MSG = abs(fft(message));
CAR = abs(fft(carrier));
MOD = abs(fft(modulated));
DEM = abs(fft(demodulated));
f = (0:N-1)*(Fs/N);
figure;
subplot(4,1,1)
plot(f, MSG)
xlim([0 700])
ylim([0 max(MSG)*1.1])
title('Message Spectrum'), grid on
subplot(4,1,2)
plot(f, CAR)
xlim([1500 2500])
ylim([0 max(CAR)*1.1])
title('Carrier Spectrum'), grid on
subplot(4,1,3)
plot(f, MOD)
xlim([1700 2700])
ylim([0 max(MOD)*1.1])
title('Modulated Spectrum'), grid on
subplot(4,1,4)
plot(f, DEM)
xlim([0 700])
ylim([0 max(DEM)*1.1])
title('Demodulated Spectrum'), grid on
