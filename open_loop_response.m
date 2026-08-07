tau = 0.7;
a0 = 1;
k = 11.2;

num = k;
den = [tau, a0, 0];
G = tf(num, den);

figure;
step(G);
title('Open-Loop Step Response');
grid on;