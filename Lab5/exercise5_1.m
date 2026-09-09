clc; clear; close all;
k = 1;

% --- W1: 4 poles, 0 zeros ---
W1 = tf(1,1) * tf(1,[1,0]) * tf(1,[1,1]) * tf(1,[1,2]) * tf(1,[1,4]);
fprintf('W1\n'); zpk(minreal(W1))
pW1 = pole(W1); zW1 = zero(W1);
n1 = length(pW1); m1 = length(zW1);
L1 = 0:(n1-m1-1);
angle_W1  = ((pi + 2*pi*L1)/(n1-m1)) * (180/pi);
asimp_W1  = (sum(pW1) - sum(zW1)) / (n1-m1);
figure(1); rlocus(W1); grid on; title('Root Locus — W1');
Wc_1 = zpk(minreal(W1/(1+W1)));
figure(5); step(6.91*Wc_1); grid on; title('W1  k=6.91')
figure(6); step(1.38*Wc_1); grid on; title('W1  k=1.38')

% --- W2: 3 poles, 1 zero ---
W2 = tf([1,1],1) * tf(1,[1,0]) * tf(1,[1,2]) * tf(1,[1,4]);
fprintf('\nW2\n'); zpk(minreal(W2))
pW2 = pole(W2); zW2 = zero(W2);
n2 = length(pW2); m2 = length(zW2);
angle_W2 = ((pi + 2*pi*(0:(n2-m2-1)))/(n2-m2)) * (180/pi);
asimp_W2 = (sum(pW2) - sum(zW2)) / (n2-m2);
figure(2); rlocus(W2); grid on; title('Root Locus — W2');
Wc_2 = zpk(minreal(W2/(1+W2)));
figure(7); step(1.51*Wc_2); grid on; title('W2  k=1.51')

% --- W3: 4 poles, 0 zeros ---
W3 = tf(0.25,1) * tf(1,[1,0]) * tf(1,[1,1]) * tf(1,[0.5,1]) * tf(1,[0.25,1]);
fprintf('\nW3\n'); zpk(minreal(W3))
pW3 = pole(W3); zW3 = zero(W3);
n3 = length(pW3); m3 = length(zW3);
angle_W3 = ((pi + 2*pi*L1)/(n3-m3)) * (180/pi);
asimp_W3 = (sum(pW3) - sum(zW3)) / (n3-m3);
figure(3); rlocus(W3); grid on; title('Root Locus — W3');
Wc_3 = zpk(minreal(W3/(1+W3)));
figure(8); step(0.691*Wc_3); grid on; title('W3  k=0.691')
figure(9); step(3.46*Wc_3);  grid on; title('W3  k=3.46')

% --- W4: 3 poles, 1 zero ---
W4 = tf([5,5],1) * tf(1,[1,2,5]) * tf(1,[1,2]) * tf(1,[1,4]);
fprintf('\nW4\n'); zpk(minreal(W4))
pW4 = pole(W4); zW4 = zero(W4);
n4 = length(pW4); m4 = length(zW4);
angle_W4 = ((pi + 2*pi*(0:(n4-m4-1)))/(n4-m4)) * (180/pi);
asimp_W4 = (sum(pW4) - sum(zW4)) / (n4-m4);
figure(4); rlocus(W4); grid on; title('Root Locus — W4');
Wc_4 = zpk(minreal(W4/(1+W4)));
