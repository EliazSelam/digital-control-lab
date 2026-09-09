T1 = 1; T2 = 0.1;                                      % time constants sys1
t = 0:0.01:10;                                          % time vector
y1 = 1-(T1/(T1-T2)*exp(-t/T1)-T2/(T1-T2)*exp(-t/T2)); % step response sys1
T1 = 1; T2 = 0.99;                                     % time constants sys2
y2 = 1-(T1/(T1-T2)*exp(-t/T1)-T2/(T1-T2)*exp(-t/T2)); % step response sys2
plot(t,y1,'b',t,y2,'r',t,0.99*ones(size(y1)),'k')
legend('y1','y2')
axis([0,10,0,1.1])
title('Step Responses of Overdamped Systems')
xlabel('time(sec)')
grid on
