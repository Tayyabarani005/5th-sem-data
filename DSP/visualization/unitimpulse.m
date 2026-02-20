close all;
clear all;
n = -10 :10;
delta = [zeros(1,10) 1 zeros(1,10)]
subplot(2,1,1)
plot(n,delta)
xlabel('n')
ylabel('delta(t)')
title('Continuous Impulse')
axis([-12 12 -1 2])

subplot(2,1,2)
s = stem(n,delta)
s.Color ='red'
xlabel('n')
ylabel('\delta[n]')
title('Discrete impulse')
axis([-12 12 -1 2])