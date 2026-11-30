clc;
clear;
close all;

n = 0:10;
N = length(n);

%% First Order System
b = [2 0 0];
a = [1 -0.9 0];

y1 = impz(b, a, N);

subplot(2,1,1);
stem(n, y1, 'filled');
grid on;
xlabel('n');
ylabel('Amplitude');
title('Impulse Response of First Order System');

%% Second Order System
b = [1 0 0];
a = [1 0.6 0.8];

y2 = impz(b, a, N);

subplot(2,1,2);
stem(n, y2, 'filled');
grid on;
xlabel('n');
ylabel('Amplitude');
title('Impulse Response of Second Order System');
