clear;
clc;
close all;


theta1 = deg2rad(30);
theta2 = deg2rad(150);
theta3 = deg2rad(-100);
theta4 = deg2rad(-45);
theta5 = deg2rad(-45);

d1 = 10; % cm
d = 0;

a1 = 0;
a2 = 17;
a3= 17;
a4 = 6;
a5 = 4;


alpha1 = 90;
alpha = 0;

A1 = [
        cos(theta1)  0   sin(theta1)   a1*cos(theta1);
        sin(theta1)   0  -cos(theta1)   a1*sin(theta1);
        0      1      0     d1;
        0      0       0      1
    ];

A2 = [
        cos(theta2)  -sin(theta2)   0   a2*cos(theta2);
        sin(theta2)   cos(theta2)  0   a2*sin(theta2);
        0      0      1     d;
        0      0       0      1
    ];

A3 = [
        cos(theta3)  -sin(theta3)   0   a3*cos(theta3);
        sin(theta3)   cos(theta3)  0   a3*sin(theta3);
        0      0      1     d;
        0      0       0      1
    ];

A4 = [
        cos(theta4)  -sin(theta4)   0   a4*cos(theta4);
        sin(theta4)   cos(theta4)  0   a4*sin(theta4);
        0      0      1     d;
        0      0       0      1
    ];

A5 = [
        cos(theta5)  -sin(theta5)   0   a5*cos(theta5);
        sin(theta5)   cos(theta5)  0   a5*sin(theta5);
        0      0      1     d;
        0      0       0      1
    ];
    
P0 = [0;0;0];

T1 = A1;
T2 = A1*A2;
T3 = A1*A2*A3;
T4 = A1*A2*A3*A4;
T5 = A1*A2*A3*A4*A5;

P1 = T1(1:3,4);
P2 = T2(1:3,4);
P3 = T3(1:3,4);
P4 = T4(1:3,4);
P5 = T5(1:3,4);

X = [P0(1) P1(1) P2(1) P3(1) P4(1) P5(1)];
Y = [P0(2) P1(2) P2(2) P3(2) P4(2) P5(2)];
Z = [P0(3) P1(3) P2(3) P3(3) P4(3) P5(3)];

plot3(X,Y,Z,'-o','LineWidth',3)

grid on
axis equal
xlabel('X')
ylabel('Y')
zlabel('Z')
