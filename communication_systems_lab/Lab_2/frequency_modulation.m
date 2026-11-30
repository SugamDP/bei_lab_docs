clc; clear; close all;
% parameters 
fs = 100000;
t = 0 : 1/fs : 0.02; 
Am = 1;
fm = 100;
Ac = 5;
fc = 2000;
Ka = 0.7;
beta = 5;
 
% message signal
m = Am * sin(2*pi*fm*t);
%carrier signal
c = Ac * sin(2*pi*fc*t);
% FM Modulation
S_fm = Ac * sin(2*pi*fc*t + beta*sin(2*pi*fm*t));
%FM Demodulation
demod_fm = fmdemod(S_fm, fc, fs, beta*fm);


%plot figure;
subplot(3, 1, 1);
plot(t, m);
title('message signal HCE079BEI016'); subplot(3, 1, 2);
plot(t, S_fm);
title('FM signal HCE079BEI016'); subplot(3, 1, 3);
plot(t, demod_fm);
title('Demodulated FM Signal HCE079BEI016');
