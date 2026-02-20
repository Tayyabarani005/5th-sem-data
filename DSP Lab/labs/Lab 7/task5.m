fs = 100; % Sampling Frequency
fc = 10;  % Carrier Frequency
t = (0:1/fs:100);
x = sin(2*pi*t);  %Message Signal
yc = sin(2*pi*fc*t); %Carrier Signal
ydouble = ammod(x,fc,fs);
lowerSidebandSignal = ssbmod(x,fc,fs);
upperSidebandSignal = ssbmod(x,fc,fs,0,'upper');
%nOW demodulate this
s1 = ssbdemod(lowerSidebandSignal,fc,fs);
s2 = ssbdemod(upperSidebandSignal,fc,fs);
figure;
plot(t,x,'k',t,s1,'r:',t,s2,'g-.');
xlim([0,2])
ylim([-1,1])
legend('Original Signal','Demodulation of Lower Sideband','Demodulation of Upper Sideband');

