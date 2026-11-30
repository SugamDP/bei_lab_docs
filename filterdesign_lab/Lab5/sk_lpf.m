R1=input('Enter the value of Resistance(ohm)R1=');
RA=input('Emter the value of Resistance (ohm)RA=');
RB=input('Emter the value of Resistance (ohm)RB=');

R2=R1;
C1=1;
C2=1;

disp('Center Frequency(W0), Quality Factor(Q) and Gain(H):')

W0=sqrt(1/(R1*R2*C1*C2))
K=1+(RB/RA)
Q=1/(3-K)


num = [0 0 (K/R1*R2*C1*C2)];
den = [1 (1/R1*C1+1/R2*C2+1/R2*C1-K/R2*C2) (1/R1*R2*C1*C2)];

disp('Transfer Function of HP Sallen Key Biquad Circuit is')
G=tf(num, den)

bode(G)
title('Frequency Response')
xlabel('Angular Frequency')
grid on
