clc;
close all; 

tf=10;dt=0.01;
Km=0.196; Tm=2;
Amp=0; Kp=100; Kd=50;

SL=inf;
sim('lab4_4')

e1=r-y; t1=t; v1=v; u1=u;


SL=20;
sim('lab4_4')

e2=r-y; t2=t; v2=v; u2=u;


figure(1)
plot(t1,e1,t2,e2)
legend('e1','e2')
title('E=r-y for SL=20')
grid on

figure(2)
plot(t1,v1,t2,v2)
legend('v1','v2')
title('v for SL=20')
grid on

figure(3)
plot(t1,e1,t2,e2)
legend('u1','u2')
title('u for SL=20')
grid on





