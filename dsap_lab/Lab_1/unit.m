t = -5 : 0.01: 5;
y = (t>=0);
subplot(2,1,1);
plot (t, y)
xlabel ('===>Time(t)');
ylabel ('===>Amplitude u(t)');
title ('Continuous Time Unit Step Signal');
axis([-5 5 -0.5 1.5]);
grid on;


n = -5 : 1: 5;
y = (n>=0);
subplot(2,1,2);
stem (n, y)
xlabel ('===>Time(n)');
ylabel ('===>Amplitude u[n]');
title ('Discrete Time Unit Step Signal');
axis([-5 5 -0.5 1.5]);
grid on;

