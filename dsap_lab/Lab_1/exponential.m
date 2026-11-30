a = input('Enter the value of a (-1 , 0, 1)');
t = -5 : 0.1: 5;
y = exp(a.*t);
subplot(2,1,1);
plot (t, y)
xlabel ('===>Time(t)');
ylabel ('===>Amplitude e(t)');
title ('Continuous Time Exponential Signal');
grid on;


n = -5 : 1: 5;
y = exp(a.*n);
subplot(2,1,2);
stem (n, y)
xlabel ('===>Time(n)');
ylabel ('===>Amplitude e[n]');
title ('Discrete Time Exponential Signal');
grid on;

