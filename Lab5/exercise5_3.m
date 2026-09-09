clc; clear; close all;

% DC motor state-space model (Quanser SRV02)
A = [0,    0.036,   5;
     0,   -0.2,  -250;
     0,    0,     -20];
B = [0; 0; 0.4];
C = [1, 0, 0];
D = 0;

wp = ss(A, B, C, D);
Wp = tf(wp);

% PID gains (Ki, Kp chosen; sweep Kd)
Ki = 2.145;
Kp = 7.1;
Kd_values = 32:0.1:33;

figure(1); hold on;
for Kd = Kd_values
    Wc     = tf([Kd, Kp, Ki], [1, 0]);
    Wopen  = Wp * Wc;
    Wclose = tf(Wopen / (1 - Wopen));
    step(Wclose);
end
grid on; hold off;
title('Closed-loop step (Kd sweep 32–33)');
stepinfo(Wclose)

% Ramp tracking
figure(2);
t = 0:1:15;
u = t;
lsim(Wclose, u, t);
grid on;
title('Ramp tracking');
