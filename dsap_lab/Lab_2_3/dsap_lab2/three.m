clc;
clear;
close all;

a = 1;

% x[n] = e^(an)u[n], finite length 5
n1 = 0:1:4;
x = exp(a*n1);

% h[n] = 1, n = 0 to 5
h = ones(1,6);
n2 = 0:1:5;

% Convolution
y = conv(x,h);

% Output index
n = (n1(1)+n2(1)):1:(n1(end)+n2(end));

subplot(3,1,1)
stem(n1,x)
grid on
xlabel('Time Domain (n)');
ylabel('Amplitude x[n]');
title('Input Sequence x[n]');
axis([-1 5 0 max(x)+10])

subplot(3,1,2)
stem(n2,h)
grid on
xlabel('Time Domain (n)');
ylabel('Amplitude h[n]');
title('Impulse Response h[n]');
axis([-1 6 0 2])

subplot(3,1,3)
stem(n,y)
grid on
xlabel('Time Domain (n)');
ylabel('Amplitude y[n]');
title('Output Response y[n] Convolution of x[n] and h[n]');
axis([-1 10 0 max(y)+10])