t = -5 : 0.01: 5;
y = t.*(t>=0);
subplot(2,1,1);
plot (t, y)
xlabel ('===>Time(t)');
ylabel ('===>Amplitude r(t)');
title ('Continuous Time Ramp Signal');
grid on;


n = -5 : 1: 5;
y = n.*(n>=0);
subplot(2,1,2);
stem (n, y)
xlabel ('===>Time(n)');
ylabel ('===>Amplitude r[n]');
title ('Discrete Time Ramp Signal');
grid on;

