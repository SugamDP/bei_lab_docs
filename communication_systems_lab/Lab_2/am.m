clc; clear; close all;
% parameters 
fs = 100000;
t = 0 : 1/fs : 0.02; Am = 1;
fm = 100;
Ac = 5;
fc = 2000;
Ka = 0.7;

% message signal
m = Am * sin(2*pi*fm*t);
%carrier signal
c = Ac * sin(2*pi*fc*t);
% AM Modulation
S_am = Ac * (1 + Ka * m) .* sin(2*pi*fc*t);

%AM Demodulation (Envelope Detection) 
env = abs(S_am);
Wn = fm/(fs/2);	
% Normalize cutoff frequency 
[b,a] = butter(5, Wn);	% 5th-order lowpass
demod = filtfilt(b,a,env);

%plot figure;
subplot(3, 1, 1);
plot(t, m);
title('Message signal HCE079BEI016'); xlabel('Time');
ylabel('Amplitude'); subplot(3, 1, 2);
plot(t, S_am);
title('AM Signal HCE079BEI016'); xlabel('Time');
 
subplot(3, 1, 3); plot(t, demod);
title('Demodulated AM Signal HCE079BEI016'); xlabel('Time');
