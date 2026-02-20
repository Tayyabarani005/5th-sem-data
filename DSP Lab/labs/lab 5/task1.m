Fs = 100000;        % Sampling frequency
t = 0:1/Fs:0.02;    
mod_index = 0.8;      % Modulation index
Am = 10;            % Amplitude
fm = 200;           % Frequency
message = Am * cos(2*pi*fm*t);
Ac = Am / mod_index;  
fc = 2000;          % Carrier frequency
carrier = Ac * cos(2*pi*fc*t);
modulated = ammod(message, fc, Fs, 0, Ac);
demodulated = amdemod(modulated, fc, Fs, 0, Ac);
figure;
subplot(4,1,1);
plot(t, message);
title('Message Signal (Time Domain)');
xlabel('Time'); ylabel('Amplitude');
subplot(4,1,2);
plot(t, carrier);
title('Carrier Signal (Time Domain)');
xlabel('Time'); ylabel('Amplitude');
subplot(4,1,3);
plot(t, modulated);
title('AM Modulated Signal (Time Domain)');
xlabel('Time'); ylabel('Amplitude');
subplot(4,1,4);
plot(t, demodulated);
title('Demodulated Signal (Time Domain)');
xlabel('Time'); ylabel('Amplitude');
