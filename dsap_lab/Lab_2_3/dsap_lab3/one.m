clc;
clear;
close all;

x1 = [1 2];
x2 = [1 2 1 1];

l1 = 0:1:length(x1)-1;
l2 = 0:1:length(x2)-1;

N = max(length(x1),length(x2));

y = cconv(x1,x2,N);

n = 0:1:N-1;

subplot(3,1,1)
stem(l1,x1)
grid on
xlabel('Time Domain (n)');
ylabel('Amplitude x_1[n]');
title('Input Sequence x_1[n]');
axis([-1 2 0 3]);

subplot(3,1,2)
stem(l2,x2)
grid on
xlabel('Time Domain (n)');
ylabel('Amplitude x_2[n]');
title('Input Sequence x_2[n]');
axis([-1 4 0 3]);

subplot(3,1,3)
stem(n,y)
grid on
xlabel('Time Domain (n)');
ylabel('Amplitude y[n]');
title('Circular Convolution y[n]');
axis([-1 4 0 6]);
disp('The Circular Convolution of x1[n] and x2[n] is ');
disp(y);
