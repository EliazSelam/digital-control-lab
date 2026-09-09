T1 = 25; T2 = 5;
Num = [1.6];
Den = [T1*T2, T1+T2, 1];
Kp = 11.875;
Kd_values = 8.2:0.1:8.6;
t = 0:0.1:30;
wp = tf(Num, Den);
figure; hold on;
for Kd = Kd_values
    wc = tf([Kd, Kp], [1]);
    wopen = wp * wc;
    wclose = tf(wopen / (1 + wopen));
    step(wclose, t);
    grid on;
end
hold off;
