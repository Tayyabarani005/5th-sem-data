fs = 100; % Sampling Frequency
fc = 10;  % Carrier Frequency
t = (0:1/fs:100);
x = sin(2*pi*t);  %Message Signal
yc = sin(2*pi*fc*t); %Carrier Signal
figure;
plot(t,x,'r',t,yc,'b--')
xlabel('Time (s)')
ylabel('Amplitude')
xlim([0,2])
ylim([-1,1])




