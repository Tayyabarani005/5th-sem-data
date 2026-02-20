x = [1,2,3,4,5];   % Input signal x[n]
h = [1,1,1,1,1];   % Impulse response h[n]
length_x = 0:length(x)-1;
length_h = 0:length(h)-1;

linear_conv = conv(h,x);   % Linear convolution in time domain
length_conv = 0:length(linear_conv)-1;

% Plot x[n], h[n], and linear convolution result

figure;
subplot(3,1,1);
stem(length_x,x,'filled');
title("X[n]");

subplot(3,1,2);
stem(length_h,h,'filled');
title("h[n]");

subplot(3,1,3);
stem(length_conv,linear_conv,'filled');
title("y[n] = conv(x,h)");

N = length(x)+length(h)-1;
% Compute FFT of x[n] and h[n]
X = fft(x,N);
mag_x = abs(X);
H = fft(h,N);
mag_h = abs(H);
% Multiply in frequency domain
y = X.*H;
% Compute IFFT to obtain time-domain result
y_fft_correct = ifft(y);

k = 0:N-1;
figure;
subplot(3,1,1);
stem(k,mag_x,'filled');
title("|x(k)|");

subplot(3,1,2);
stem(k,mag_h,'filled');
title("|h(k)|");

subplot(3,1,3);
stem(k,y_fft_correct,'filled');
title("y[n] using FFT (N = 9)");


new_N = 6;    % Incorrect FFT size

X = fft(x,new_N);
mag_x = abs(X);
H = fft(h,new_N);
mag_h = abs(H);

new_y = X.*H;
y_fft_6 = ifft(new_y);

new_k = 0:new_N-1;

figure;
subplot(2,1,1);
stem(k,y_fft_correct,'filled');
title("y[n] using FFT (N = 9) - Linear Convolution");

subplot(2,1,2);
stem(new_k,y_fft_6,'filled');
title("y[n] using FFT (N = 6) - Circular Convolution");




