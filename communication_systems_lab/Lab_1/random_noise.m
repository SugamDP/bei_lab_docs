Fs = 1000;
t = 0 : 1/Fs : 1 - 1/Fs;
xi = sin(2*pi*50*t);
x = xi + randn(size(t));
figure;
subplot(2,1,1)
plot(t,x)
xlabel('Time(s)')
ylabel('Amplitude')
title('Noisy Sinusoidal Signal(Time Domain) | HCE079BEI016')
grid on
subplot(2,1,2)
[Pxx,f] = pwelch(x,[],[],[],Fs);
plot(f,10*log10(Pxx))
xlabel('Frequency(Hz)')
ylabel('Power/Frequency(dB/Hz)')
title('PSD of Noisy Sinusoidal Signal | HCE079BEI016')
grid on
