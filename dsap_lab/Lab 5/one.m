clc;
clear;
close all;

% Input Sequence
x = input('Enter the discrete sequence x[n] = ');
N = length(x);

% FFT
Xk = fft(x, N);

% IFFT
xn = ifft(Xk);

% Display Results
disp('FFT of x[n] = ');
disp(Xk);

disp('Recovered sequence using IFFT = ');
disp(real(xn));

% Time Index
n = 0:N-1;

%% Input Sequence
subplot(2,2,1);
stem(n, x, 'filled');
grid on;
xlabel('n');
ylabel('Amplitude');
title('Input Sequence');

%% Magnitude Spectrum
magnitude = abs(Xk);

subplot(2,2,2);
stem(n, magnitude, 'filled');
grid on;
xlabel('k');
ylabel('Magnitude');
title('Magnitude Spectrum');

%% Phase Spectrum
phase = angle(Xk);

subplot(2,2,3);
stem(n, phase, 'filled');
grid on;
xlabel('k');
ylabel('Phase (radians)');
title('Phase Spectrum');

%% Recovered Sequence (IFFT)
subplot(2,2,4);
stem(n, real(xn), 'filled');
grid on;
xlabel('n');
ylabel('Amplitude');
title('Recovered Sequence (IFFT)');
