clc
clear
close all

y12 = 5 - 1j*15;
y13 = 1.25 - 1j*3.75;
y23 = 1.67 - 1j*5;
y24 = 1.67 - 1j*5;
y25 = 2.5 - 1j*7.5;
y34 = 10 - 1j*30;
y45 = 1.25 - 1j*3.75;

y11 = y12 + y13;
y22 = y12 + y23 + y24 + y25;
y33 = y13 + y23 + y34;
y44 = y24 + y34 + y45;
y55 = y25 + y45;

% Admittance Matrix
Y = [y11, -y12, -y13, 0, 0;
    -y12, y22, -y23, -y24, -y25;
    -y13, -y23, y33, -y34, 0;
    0, -y24, -y34, y44, -y45;
    0, -y25, 0, -y45, -y55];

B = -imag(Y);

% Using Bus 1 as the reference,
%   row 1 of P represents Bus 2

P = [20;
    -45;
    -40;
    -60];

% Base Power
BaseP = 100;

P = P./100;

% Remove the first row and column with the first bus
%   since it's our reference
B(1,:) = [];
B(:,1) = [];

% Find the phase angles
delta = inv(B)*P;
