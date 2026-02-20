fs = 100; % Sampling Frequency
fc = 10;  % Carrier Frequency
t = (0:1/fs:2);
x = sin(2*pi*t);  %Message Signal
yc = sin(2*pi*fc*t); %Carrier Signal
ydouble = ammod(x,fc,fs);
lowerSidebandSignal = ssbmod(x,fc,fs);
upperSidebandSignal = ssbmod(x,fc,fs,0,'upper');
figure;
subplot(3,1,1)
plot(t,ydouble);
title('Double sideband Modulated Signal');
xlabel('Time');
ylabel('Amplitude');
subplot(3,1,2)
plot(t,lowerSidebandSignal);
title('Single Lower sideband Modulated Signal');
xlabel('Time');
ylabel('Amplitude');
subplot(3,1,3)
plot(t,upperSidebandSignal);
title('Single Upper sideband Modulated Signal');
xlabel('Time');
ylabel('Amplitude');