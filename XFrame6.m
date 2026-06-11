

clear; close all; clc;

m1=[197.5 -192.5 0];
m2=[-197.5 192.5 0];
m3=[197.5 192.5 0];
m4=[-197.5 -192.5 0];
hold on
set(gca, 'XAxisLocation', 'origin', 'YAxisLocation', 'origin')
plot3([m1(1) m2(1)],[m1(2) m2(2)],[m1(3) m2(3)],LineWidth=7,Color='k')
plot3([m3(1) m4(1)],[m3(2) m4(2)],[m3(3) m4(3)],LineWidth=7,Color='k')
text(197.5,-192.5,0,"M1","Position",[200,-200,0],FontSize=20)
text(-197.5,192.5,0,"M2","Position",[-200,210,0],FontSize=20)
text(197.5,192.5,0,"M3",'Position',[200,200,0],FontSize=20)
text(-197.5,-192.5,0,"M4",'Position',[-200,-210,0],'FontSize',20)

height = input('Please enter the distance between motor 1 and 3 (see diagram): ');
width  = input('Please enter the distance between motor 1 and 4 (see diagram): ');

close all;

m1x = width/2;
m3x = m1x;

m2x = -m1x;
m4x = -m1x;

m2y = height/2;
m3y = m2y;

m1y = -m2y;
m4y = -m2y;

m1=[m1x m1y 0];
m2=[m2x m2y 0];
m3=[m3x m3y 0];
m4=[m4x m4y 0];

close all;
hold on
set(gca, 'XAxisLocation', 'origin', 'YAxisLocation', 'origin')
plot3([m1(1) m2(1)],[m1(2) m2(2)],[m1(3) m2(3)],LineWidth=7,Color='k')
plot3([m3(1) m4(1)],[m3(2) m4(2)],[m3(3) m4(3)],LineWidth=7,Color='k')
text(m1x,m1y,0,"M1","Position",[m1x,m1y,0],FontSize=20)
text(-197.5,192.5,0,"M2","Position",[m2x,m2y,0],FontSize=20)
text(197.5,192.5,0,"M3",'Position',[m3x,m3y,0],FontSize=20)
text(-197.5,-192.5,0,"M4",'Position',[m4x,m4y,0],'FontSize',20)

d1x = input('Motor 1: Enter the x ouput from the acclerometer: ');
d1y = input('Motor 1: Enter the y ouput from the acclerometer: ');
d1z = input('Motor 1: Enter the z ouput from the acclerometer: ');

d3x = input('Motor 3: Enter the x ouput from the acclerometer: ');
d3y = input('Motor 3: Enter the y ouput from the acclerometer: ');
d3z = input('Motor 3: Enter the z ouput from the acclerometer: ');

d1 = [d1x d1y d1z];
d3 = [d3x d3y d3z];

d1 = d1/norm(d1);
d3 = d3/norm(d3);

n = cross(d1, d3);
n1 = cross(d1, n);
n3 = cross(d3, n);

c1 = m1 + (((m3-m1) * n3')/(d1*n3'))*d1;
c3 = m3 + (((m1-m3) * n1')/(d3*n1'))*d3;


% final answer
center_mass = (c1 + c3)/2;

fprintf('\nThe center of mass is at (%.2f, %.2f, %.2f)\n', ...
    center_mass(1),center_mass(2),center_mass(3))

% create plumb bob representations
num_pts1 = 10;
num_pts3 = 20;

% create many evenly spaced points.
t1 = linspace(0, sqrt(width^2 + height^2), num_pts1)';
t3 = linspace(0, sqrt(width^2 + height^2), num_pts3)';

line1 = m1 + t1 .* d1;
line3 = m3 + t3 .* d3;

plot3(line3(:,1),line3(:,2),line3(:,3),LineWidth=2,Color='b')
plot3(line1(:,1),line1(:,2),line1(:,3),LineWidth=2,Color='r')

% put a sphere at the center of mass
[X,Y,Z] = sphere;

% set scale
scale = 500;
X = X * sqrt(width^2 + height^2)/scale;
Y = Y * sqrt(width^2 + height^2)/scale;
Z = Z * sqrt(width^2 + height^2)/scale;

% plot center of mass
surf(X+center_mass(1),Y+center_mass(2),Z+center_mass(3),'EdgeColor', 'none', ...
    'FaceColor', 'g')
plot3(center_mass(1),center_mass(2),center_mass(3),LineWidth=2,Color='g',MarkerFaceColor='g',Marker='o',MarkerSize=5)