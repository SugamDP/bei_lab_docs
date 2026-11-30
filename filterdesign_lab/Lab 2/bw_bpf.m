wl = input('Enter the lower cutoff frequency (Hz) wl=');
wu = input('Enter the upper cutoff frequency (Hz) wu=');
n = input('Enter order of filter n=');

[b, a] = butter(n, [wl wu], 'stop');
freqz(b,a);



