%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%                                                       %%%
%%%                      INITIALIZER                      %%%
%%%                                                       %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

close all
clear all
clc

%%

%%%%%%% FEATURES %%%%%
Fs = 32000;        % [s] Sample Time
Ts = 1/Fs;         % [Hz] Sample Freq
a = (2*pi/3);      % Phase Shift
Us = sqrt(2)*230;  % [Volt] Voltage Supply
f = 50;            % [Hz] Frequency Supply

npoint=Fs;         % Data aquisition points 
L=2;               % Simulation Time

%%
%%%%%%% PARAMETERS E.C. %%%%%%%%%% 
             %Potencia   kW
Rc = 2100;           % [Ohm] Magnetic Losses Resistance 
Rs = 2.1;             % [Ohm] Stator Phase Resistance
Rr = 2.4262;             % [Ohm] Rotor Phase Resistance
Lls = 0.01505;          % [H] Stator Phase Leakage Inductance
Llr = 0.01505;          % [H] Rotor Phase Leakage Inductance
Lm = 0.28179;           % [H] Mutual/Magnetization Inductance
J = 0.00897;            % [kgm^2] Moment of Inercia of Rotor
p = 2;                 % Number of Pole's Pairs

%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%           ABCDEF FRAME         %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Rss = Rs*eye(3,3);  %[Ohm] Matrix Stator Resistance
Rrr = Rr*eye(3,3);  %[Ohm] Matrix Rotor Resistance
Msr = (2/3)*Lm;     %[H] Maximum Value of the mutual inductance between stator and rotor phase
LA = (2/3)*Lm;      %[H] Stator n Rotor Phase Self-Inductance LA,LB,LC,LD,..

%%%% Matrix Indutancia propria do estator Lls+Lms
Lss = [((2/3*Lm)+Lls) -1/3*Lm -1/3*Lm;...
       -1/3*Lm ((2/3*Lm)+Lls) -1/3*Lm;...
       -1/3*Lm -1/3*Lm ((2/3*Lm)+Lls)];...
     
%%%% Matrix Indutancia propria do rotor Llr+Lms
Lrr = [((2/3*Lm)+Llr) -1/3*Lm -1/3*Lm;...
       -1/3*Lm ((2/3*Lm)+Llr) -1/3*Lm;...
       -1/3*Lm -1/3*Lm ((2/3*Lm)+Llr)];...

%%%%  Matrix Mutual Inductances Between STATOR n ROTOR
Lsr = [0 2*(pi/3) -2*(pi/3);...
       -2*(pi/3) 0 2*(pi/3);...
       2*(pi/3) -2*(pi/3) 0];
 
%%%%  Matrix Mutual Inductances Between ROTOR n STATOR
Lrs = transpose(Lsr);

          
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% SC FAULT MATRIX & Factors   %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%Load Torque
ST = 0.7;         % Step Ttime
IV = 0;           % Initial Value
FV = 4;          % Final Value
%%

disp('----- READY -----')