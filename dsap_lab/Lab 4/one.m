clc;
clear;
close all;

% Input Sequence
xn = input('Enter the sequence x[n]: ');

N = length(xn);

% Initialize DFT and IDFT arrays
xk = zeros(1,N);
ixn = zeros(1,N);

%% DFT Calculation
for k = 0:N-1
    for n = 0:N-1
        xk(k+1) = xk(k+1) + xn(n+1)*exp(-1i*2*pi*k*n/N);
    end
end

disp('DFT values of x[n]:');
disp(xk);

%% Plot Input Sequence
t = 0:N-1;

subplot(2,2,1);
stem(t, xn, 'filled');
grid on;
xlabel('n');
ylabel('Amplitude');
title('Input Sequence');

%% Magnitude Spectrum
magnitude = abs(xk);

subplot(2,2,2);
stem(t, magnitude, 'filled');
grid on;
xlabel('k');
ylabel('Magnitude');
title('Magnitude Spectrum');

%% Phase Spectrum
phase = angle(xk);

subplot(2,2,3);
stem(t, phase, 'filled');
grid on;
xlabel('k');
ylabel('Phase (radians)');
title('Phase Spectrum');

%% IDFT Calculation
for n = 0:N-1
    for k = 0:N-1
        ixn(n+1) = ixn(n+1) + xk(k+1)*exp(1i*2*pi*k*n/N);
    end
    ixn(n+1) = ixn(n+1)/N;
end

disp('Recovered sequence using IDFT:');
disp(real(ixn));    

%% Plot Recovered Sequence
subplot(2,2,4);
stem(t, real(ixn), 'filled');
grid on;
xlabel('n');
ylabel('Amplitude');
title('Recovered Sequence (IDFT)');
