t = -5 : 0.01: 5;
y = 1.*(t>0);
subplot(2,1,1);
plot (t, y)
hold on;
y = -1.*(t<0);
plot (t, y);
xlabel ('===>Time(t)');
ylabel ('===>Amplitude r(t)');
title ('Continuous Time Signum Signal sgn(t)');
axis ([-5 5 -2 2]);
grid on;


n = -5 : 1: 5;
y = 1.*(n>0);
subplot(2,1,2);
stem (n, y);
hold on;
y = -1.*(n<0);
stem (n, y);
xlabel ('===>Time(n)');
ylabel ('===>Amplitude sgn[n]');
title ('Discrete Time signum Signal sgn[n]');
grid on;

