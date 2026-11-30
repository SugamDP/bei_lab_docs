R1 = input('Enter the value of Resistance (ohn) R1 =');
R2 = input('Enter the value of Resistance (ohn) R2 =');
R3 = input('Enter the value of Resistance (ohn) R3 =');

R4=1;
C1=1;
C2=1;

num = [-1 (1/R1*C1) (-1/R2*R4*C1*C2)];
den = [1 (1/R1*C1) (1/R2*R4*C1*C2)];
disp('Transfer Function of LP Tow Thomas Biquad Circuit is')
G = tf(num, den)

bode(G)
title('Frequency Response')
title('Angular Frequency')
grid on

disp('Centre Frequency (W0), Quality Factor (Q) and Gain (H)')
W0 = sqrt(1/(R2*R4*C1*C2))
Q = W0*(R1*C1)
H=R1/R3
