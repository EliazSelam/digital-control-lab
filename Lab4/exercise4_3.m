clc;
clear;

tf = 10; dt = 0.01;
Km = 0.196; Tm = 2;
Amp = 0;
Kp = 100; Kd = 50;

sim('lab4_3')

figure(1)
plot(t, err, t, r-y)
title('err and r-y for: Kp=100 Kd=50 n(t)=0')
legend('err(t)', 'r(t)-y(t)')
grid on;

figure(2)
plot(t, r, t, y)
title('r and y for: Kp=100 Kd=50 n(t)=0')
legend('r(t)', 'y(t)')
grid on;

figure(3)
plot(t, u)
title('u for: Kp=100 Kd=50 n(t)=0')
legend('control signal')
grid on;

% Closed-loop TF analysis
Num1 = [0.196, 9.8];
Den1 = [2, 2.965, 19.6];
Wo1  = tf(Num1, Den1);
figure(4); step(Wo1); grid on;
info1 = stepinfo(Wo1)

Num2 = [1.96, 19.6];
Den2 = [2, 2.965, 19.6];
Wo2  = tf(Num2, Den2);
figure(5); step(Wo2); grid on;
info2 = stepinfo(Wo2)
