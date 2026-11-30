clc;
clear;
close all;

% x[n] = ?(k=0 to 2) ?[n-k]
x = [1 1 1];
n1 = 0:1:2;

% h[n] = 2^n {u[n] - u[n-3]}
h = [1 2 4];
n2 = 0:1:2;

% Convolution
y = conv(x,h);

% Output index
n = (0+0):1:(2+2);

subplot(3,1,1)
stem(n1,x)
grid on
xlabel('Time Domain (n)');
ylabel('Amplitude x[n]');
title('Input Sequence x[n]');
axis([-1 3 -1 2])

subplot(3,1,2)
stem(n2,h)
grid on
xlabel('Time Domain (n)');
ylabel('Amplitude h[n]');
title('Impulse Response of h[n]');
axis([-1 3 -1 5])

subplot(3,1,3)
stem(n,y)
grid on
xlabel('Time Domain (n)');
ylabel('Amplitude y[n]');
title('Output Response y[n] Convolution of x[n] and h[n]');
axis([-1 5 -1 8])