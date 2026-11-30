clc;
clear;
close all;

disp('Difference Equation of a Digital System');

% User Inputs
N = input('Enter the desired impulse response length = ');
b = input('Enter the coefficients of x[n] terms = ');
a = input('Enter the coefficients of y[n] terms = ');

% Impulse Response
h = impz(b, a, N);

% Display Result
disp('Impulse response of the system h[n] = ');
disp(h);

% Time Index
n = 0:N-1;

% Plot Impulse Response
subplot(2,1,1);
stem(n, h, 'filled');
grid on;
xlabel('Time Index (n)');
ylabel('h[n]');
title('Impulse Response');

% Plot Pole-Zero Diagram
subplot(2,1,2);
zplane(b, a);      % Use zplane instead of splane
grid on;
title('Pole-Zero Plot of H(z)');
