T_m = 0.2; T_d = 1;
TN = [0, 0.1, 0.5, 0.707, 1, 1.2];
t = 0:0.01:15;
u = sin(2*pi*t); u_1 = t;

figure(1); hold on; grid on;
for i = 1:length(TN)
    tau_N = TN(i);
    Den = [T_m*T_d, T_m+T_d, 1];
    Num = [tau_N, 1];
    sys = tf(Num, Den);
    step(sys, t);
    legendStringsStep{i} = ['\tau_N = ', num2str(tau_N)];
end
title('Step Responses for Different \tau_N Values');
xlabel('Time (s)'); ylabel('Response'); legend(legendStringsStep); hold off;

figure(2); hold on; grid on;
for i = 1:length(TN)
    tau_N = TN(i);
    Den = [T_m*T_d, T_m+T_d, 1];
    Num = [tau_N, 1];
    sys = tf(Num, Den);
    [y, t_out] = lsim(sys, u, t);
    plot(t_out, y);
    legendStringsSin{i} = ['\tau_N = ', num2str(tau_N)];
end
title('Sinusoidal Input Responses for Different \tau_N Values');
xlabel('Time (s)'); ylabel('Response'); legend(legendStringsSin); hold off;

figure(3); hold on; grid on;
for i = 1:length(TN)
    tau_N = TN(i);
    Den = [T_m*T_d, T_m+T_d, 1];
    Num = [tau_N, 1];
    sys = tf(Num, Den);
    lsim(sys, u_1, t);
    legendStrings{i} = ['\tau_N = ', num2str(tau_N)];
end
title('Ramp Input Responses for Different \tau_N Values');
xlabel('Time (s)'); ylabel('Response'); legend(legendStrings); hold off;
