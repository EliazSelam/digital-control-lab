A = [0, 1, 0; -0.0071, -0.111, 0.12; 0, 0.07, -0.3];
B = [0; -0.095; 0.072];
C = [1, 0, 0];
D = [0];
wp = ss(A, B, C, D);
Wp = tf(wp);
Ki = 2.145; Kp = 7.1;
Kd_values = 32:0.1:33;
figure(1); hold on;
for Kd = Kd_values
    Wc = tf([Kd, Kp, Ki], [1, 0]);
    Wopen = Wp * Wc;
    Wclose = tf(Wopen / (1 - Wopen));
    step(Wclose);
end
stepinfo(Wclose)
grid on; hold off;
figure(2);
t = 0:1:15; u = t;
lsim(Wclose, u, t);
grid on;
