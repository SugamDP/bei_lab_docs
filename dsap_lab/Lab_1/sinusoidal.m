a = input('Enter the Amplitude');
f = input('Enter the frequency');
t = -5 : 0.1: 5;
y = a .* sin(2.*pi.*f.*t);
subplot(2,1,1);
plot (t, y)
xlabel ('===>Time(t)');
ylabel ('===>Amplitude sin(t)');
title ('Continuous Time Sinusoidal Signal');
grid on;


n = -5 : 1: 5;
y = a .* sin(2.*pi.*f.*n);
subplot(2,1,2);
stem (n, y)
xlabel ('===>Time(n)');
ylabel ('===>Amplitude sin[n]');
title ('Discrete Time Sinusodial  Signal');
grid on;

