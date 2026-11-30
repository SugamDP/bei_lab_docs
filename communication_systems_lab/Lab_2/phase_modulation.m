clc; clear; close all;
% parameters 
fs = 100000;
t = 0 : 1/fs : 0.02; Am = 1;
fm = 100;
Ac = 5;
fc = 2000;
kp = 2;
% message signal
m = Am * sin(2*pi*fm*t);
%PM modulation
S_pm = Ac*sin(2*pi*fc*t + kp*m);
%PM Demodulation
demod_pm = pmdemod(S_pm,fc,fs,kp);
%plot figure;
subplot(3,1,1);
plot(t,m);
title('Message Signal HCE079BEI016'); subplot(3,1,2);
plot(t,S_pm);
title('PM Signal HCE079BEI016'); subplot(3,1,3);
plot(t,demod_pm);
title('Demodulated Signal HCE079BEI016');
