clc;
close all;

tf = 10; dt = 0.01;
Km = 0.196; Tm = 2;
Amp = 0; Kp = 100; Kd = 50;

% No saturation
SL = inf;
sim('lab4_4')
e1 = r-y; t1 = t; v1 = v; u1 = u;

% With saturation SL=20
SL = 20;
sim('lab4_4')
e2 = r-y; t2 = t; v2 = v; u2 = u;

figure(1)
plot(t1, e1, t2, e2)
legend('e (no sat)', 'e (SL=20)')
title('E = r-y  —  Saturation comparison')
grid on

figure(2)
plot(t1, v1, t2, v2)
legend('v (no sat)', 'v (SL=20)')
title('v — Saturation comparison')
grid on

figure(3)
plot(t1, u1, t2, u2)
legend('u (no sat)', 'u (SL=20)')
title('u — Saturation comparison')
grid on
