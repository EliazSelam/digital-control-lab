TA = [0, 0.5, 1, 2];
t = 0:0.01:15;
u = sin(t); u_1 = t;

figure(1); hold on;
for i = 1:length(TA)
    tau_A = TA(i);
    Num = 1;
    Den = conv([1, 1, 1], [tau_A, 1]);
    sys = tf(Num, Den);
    step(sys, t);
    legendStringsStep{i} = ['\tau_A = ', num2str(tau_A)];
end
title('Step Responses for Different \tau_A Values');
xlabel('Time (s)'); ylabel('Response'); legend(legendStringsStep); grid on; hold off;

figure(2); hold on; grid on;
for i = 1:length(TA)
    tau_A = TA(i);
    Num = 1;
    Den = conv([1, 1, 1], [tau_A, 1]);
    sys = tf(Num, Den);
    [y, t_out] = lsim(sys, u, t);
    plot(t_out, y);
    legendStringsSin{i} = ['\tau_A = ', num2str(tau_A)];
end
title('Sinusoidal Input Responses for Different \tau_A Values');
xlabel('Time (s)'); ylabel('Response'); legend(legendStringsSin); hold off;

figure(3); hold on;
for i = 1:length(TA)
    tau_A = TA(i);
    Num = 1;
    Den = conv([1, 1, 1], [tau_A, 1]);
    sys = tf(Num, Den);
    lsim(sys, u_1, t);
    legendStrings{i} = ['\tau_A = ', num2str(tau_A)];
end
title('Ramp Input Responses for Different \tau_A Values');
xlabel('Time (s)'); ylabel('Response'); legend(legendStrings); hold off; grid on;
