x = [0.5 0 0.75 0 0 1];
n1 = -2:1:3;

h = [1 0.75 0.5];
n2 = 0:1:2;

n = (-2+0):1:(3+2);
y = conv(x,h)

subplot(3,1,1)
stem(n1,x)
grid on
xlabel('Time Domain (n)');
ylabel('Amplitude x[n]');
title('Input Sequence x[n]');
axis([-3 4 -1 2])


subplot(3,1,2)
stem(n2,h)
grid on
xlabel('Time Domain (n)');
ylabel('Amplitude h[n]');
title('Impulse Response of h[n]');
axis([-3 4 -1 2])

subplot(3,1,3)
stem(n,y)
grid on
xlabel('Time Domain (n)');
ylabel('Amplitude y[n]');
title('Output Response y[n] Convolution of x[n] and h[n]');
axis([-3 6 -1 2])





