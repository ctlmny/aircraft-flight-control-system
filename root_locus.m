% Define Plant Parameters
tau = 0.7; a0 = 1; k = 11.2;
num = k;
den = [tau, a0, 0];
G = tf(num, den);
% Open-loop Root Locus
figure;
rlocus(G);
title('Root Locus of the Open-Loop Plant');
grid on;


% Add a PD controller: Tune Kp and Kd
Kp = 1.2;
Ki = 0;
Kd = 0.35;
% PID Controller Transfer Function
C = pid(Kp, Ki, Kd);
% Open-loop system with PID
open_loop = C * G;
% New Root Locus
figure;
rlocus(open_loop);
title('Root Locus with PID Controller');
grid on;

% Closed-loop system
T = feedback(open_loop, 1);
% Step Response
figure;
step(T);
title('Closed-Loop Step Response with PID');
grid on;
% Display performance metrics
stepinfo(T)



 % Closed-loop system
 T = feedback(C*G, 1);

 % Step response
 figure;
 step(T);
 title('Closed-Loop Step Response');
 grid on;