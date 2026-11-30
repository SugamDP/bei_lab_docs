%implementation of butterworth filter using MATLAB

fc = input('Enter the cutoff frequency (Hz) fc=');
fs = input('Enter the sampling frequency (Hz) fs=');
wl = input('Enter the lower cutoff frequency (Hz) wl=');
wu = input('Enter the upper cutoff frequency (Hz) wu=');
n = input('Enter order of filter n =');


title('Frequency response of Butterworth low pass filer')
[b, a] = butter(n, fc/(fs/2), 'low');
subplot(2,2,1);
freqz(b, a)
disp(a)
disp(b)


%implementation of butterworth filter using MATLAB

title('Frequency response of Butterworth high pass filer')
[b, a] = butter(n, fc/(fs/2), 'high');
subplot(2,2,2);
freqz(b, a)
disp(a)
disp(b)



[b, a] = butter(n, [wl wu], 'stop');
subplot(2,2,3);
freqz(b,a);




