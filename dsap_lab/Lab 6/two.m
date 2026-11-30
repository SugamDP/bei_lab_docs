clc;
clear;
close all;

% Difference Equation:
% y[n] - 5y[n-1] = x[n] + 4x[n-1]

b = input('Enter the numerator coefficients = ');
a = input('Enter the denominator coefficients = ');

% Frequency vector
w = 0:pi/256:2*pi;

% Frequency response
[h,w] = freqz(b,a,w);

% Magnitude Response
subplot(2,1,1);
plot(w, abs(h), 'LineWidth', 1.5);
grid on;
xlabel('Frequency (\omega) [rad/sample]');
ylabel('|H(e^{j\omega})|');
title('Magnitude Response');

% Phase Response
subplot(2,1,2);
plot(w, angle(h), 'LineWidth', 1.5);
grid on;
xlabel('Frequency (\omega) [rad/sample]');
ylabel('Phase (radians)');
title('Phase Response');