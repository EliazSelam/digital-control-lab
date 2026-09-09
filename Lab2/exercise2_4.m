T=1; ks=0.5;                                % time constant & damping ratio sys1
Td=T/ks; wd=sqrt(1-ks^2)/T;                % damped time constant sys1
q=ks/sqrt(1-ks^2);                         % constant q sys1
t = 0:0.01:10;
y1 = 1-exp(-t/Td).*(cos(wd*t)+q*sin(wd*t));
T=1; ks=0.707;                              % damping ratio sys2
Td=T/ks; wd=sqrt(1-ks^2)/T;
q=ks/sqrt(1-ks^2);
y2 = 1-exp(-t/Td).*(cos(wd*t)+q*sin(wd*t));
plot(t,y1,'b',t,y2,'r',t,0.99*ones(size(y1)),'k--',t,1.01*ones(size(y1)),'k--')
title('Step Responses of Underdamped Systems')
xlabel('time (sec)')
grid on
