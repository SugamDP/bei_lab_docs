%implementation of butterworth filter using MATLAB

fc = input('Enter the cutoff frequency (Hz) fc=');
fs = input('Enter the sampling frequency (Hz) fs=');
n = input('Enter order of filter n =');
title('Frequency response of Butterworth low pass filer')
[b, a] = butter(n, fc/(fs/2), 'low');
freqz(b, a)
disp(a)
disp(b)
