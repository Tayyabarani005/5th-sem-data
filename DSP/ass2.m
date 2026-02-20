x = [1,2,3,4,5];
h = [1,1,1,1,1];
length_x = 0:length(x)-1;
length_h = 0:length(h)-1;



figure;
subplot(3,1,1);
stem(length_x,x,'filled');
title("X[n]");

subplot(3,1,2);
stem(length_h,h,'filled');
title("h[n]");

