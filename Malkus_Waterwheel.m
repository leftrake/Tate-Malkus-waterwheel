%The Malkus Waterwheel Simulation
%Tate Duensing - Durham Academy ADV Physics
%Notes are at the top for equations
%Notes are from https://youtu.be/HljJv7Hf6Zo, https://youtu.be/U-bWDtbB4qY, and https://www.birmingham.ac.uk/Documents/college-eps/chemical/Weblab/LorenzWheel.pdf
%Code is further below







%Lorenz equations as follows
    %dx/dt = sigma(y-x)
    %dy/dt = x(rho-z)-y
    %dz/dt = (x*y)-(beta*z)
%Water wheel follows a special case of Lorenz equations
%Water Wheel Parameters
    %Q = Input water mass rate
    %lambda = Cup leakage
    %phi = Tilt angle from vertical
    %g = Gravitational acceleration
    %R = Radius where cups are located
    %I0 = Initial moment of inertia before water
    %alpha = Axle friction
    %h = Time step
    %T = Total time
    %omega0 = Initial angular velocity
    %x0 = Initial x position of center of mass
    %y0 = Initial y position of center of mass
 %What gets calculated
    %a_coef = M*g*sin(phi)/I = Gravity torque factor
    %f_coef = alpha/I+lambda*(Iw/I) = Total damping factor
    %N = T/h = Number of steps
    %M = Q/lambda = Mass of water
    %Iw = MR^2 = Water moment of inertia
    %I = I0+Iw = Total moment of inertia
    %domega = a_coef*x(n)-f_coef*omega(n) = Angular acceleration
    %dx = omega(n)*y(n)-lambda*x(n) = X pos of center of mass
    %dy = -omega(n)*x(n)-lambda*y(n)+lambda*R = Y pos of center of mass

    %notes from video
        %w(t) = angular velocity of wheel
        %theta = angle in lab frame
        %theta = 0 -> 12:00 in lab frame
        %Q(theta) = rate at which water is pumped in
        %r = radius of wheel
        %m(theta,t) = mass distribution of water around the rim
        %Mass between theta1 and theta2 is M = integral of m(theta,t) from
        %theta 1 to theta 2
        %Variables 
            %w(t) , m(theta,t)
            %derive governing equations for these
        %1 Conservation of mass
   %partial(m)/partial(t) = Q - Km - omega(partial(m)/partial(theta))
                %here Q is inflow and Km is leakage rate last term is
                %transport
           %Consider any sector [theta 1 , theta 2 fixed in space]
                %Let M = integral of m(theta,t) from theta 1 to theta 2
                %In time delta(t), Delta(M) will approximate delta(t)[
                %integral of Q(theta) from theta 1 to theta 2 - integral of
                %Km from theta 1 to theta 2] + m(theta 1)omega(delta(t)) -
                %m(theta 2)omega(delta(t))
           %also m(theta 1) - m(theta 2) = - integral partialm/partialtheta
           %from theta 1 to theta 2
           %so delta(M) is approx delta(t)[integral (Q - Km -
           %omega(partialm/partialtheta)from theta 1 to theta 2
           %M dot = i[integral (Q - Km - omega(partial(m)/partial(theta))from theta 1 to theta 2
           %M dot = integral (partial(m)/partial(t)) from theta 1 to theta 2 
           %so partialm/partialt = Q - Km -
           %omega(partial(m)/partial(theta))
        %2 Newton's law (expressed as torque tolerance)
            %suppose I(t) = moment of inertia of wheel
            %(I w) dot = - v(omega) + torque due to gravity 
            % v(omega) linear damping due to brake + inertial damping 
            %In sector d(theta) mass d(M) = md(theta) 
            %torque d(tau) = d(M) grsin(theta)
            %geffective = g0(sin(alpha))
            %g0 = 9.8m/s^2
            %Tau = integral of g(r)*m(theta,t)sin(theta) from 0 to 2pi
         %d/dt(I*omega) = -v*omega + g*r(integral of m(theta,t)sin(theta)of
         %0 to 2pi)
         %Fact: I(t) approaches constant as t approaches infinity
         %even if omega(t) is complicated
         %M dot = Qtot - KM
         %M dot = integral of partialm/partialtheta from 0 to 2pi =
         %integral of [Q-Km-omega(partialm/partialtheta] from 0 to 2pi =
         %Qtot - KM - omega*(integral of partialm/partial theta from 0 to
         %2pi)
         %M approaches Qtot/K as t approaches infinity
         %which is just t >> 1/K
         %I = MR^2 + Iwheel
  %I*omegdot = -v*omega + g*r*integral m(theta,t) from 0 to 2pi
         %Since m(theta,0) is 2pi pedriodic in theta, write
         %m(theta,t) = summation n = 0 to infinity of alphasubn(t) *sin
         %n(theta)) + bsubn(t) *cos n(theta)
         %Derive ODEs for asubn,bsubn, n = 0,1,2 ...
         %Let Q(theta) = summation n=0 to infinity of q*n*cosn(theta)
         %Because water is symmetrically added at the top
         %partial/partialt(summation of (asubn*sinn(theta) +
         %bsubn*cosn(theta))) = -omega*partial/partialtheta(summation of
         %(asubn*sinn(theta) + bsubn*cosn(theta))) + summation of (qsubn
         %cosn(theta)) - K(summation of (asubn*sinn(theta) +
         %bsubn*cosn(theta))
      %sinn(theta) : asubndot = n*omega*bsubn - K*asubn
      %cosn(theta) : bsubndot = -n*omega*asubn + qsubn - Kbsubn
         %n = 0,1,2 ...
         %Now substitute Fourier for m(theta,t) into I*omegdot = -v*omega 
         %+ g*r*integral m(theta,t) from 0 to 2pi
         %I*omegadot = -v*omega + g*r(integral of the summation of
         %(asubn*sinn(theta) + bsubn*cosn(theta))
         %All orthoganal to sin(theta)
         %g*r*integral = 1/2*2pi*gr*asub1  so..
      %I*omegadot = -v*omega + pi*g*r*asub1
         %omega,asub1,bsub1 decouple exactly for all asubn bsubn with n
         %greater than or equal 2
         %asub1dot = omega*bsub1 - Kasub1
         %bsub1dot = -omega*asub1 + qsub1 - K*bsub1
         %omegadot = -V/I*omega + pi*g*r/I*asub1
    %SECOND VIDEO NOTES
         %Fixed pts
         %asub1dot = 0 then asub1 = omega*bsub1/K
         %bsub1dot = 0 then omega*asub1 = qsub1 - Kbsub1
         %omegadot = 0 then asub1 = v*omega/pi*g*r
         %Eliminate asub1 from 1st and 2nd
         %bsub1 = K*qsub1/(omega^2 + K^2)
         %1st and 3rd mean that omega*bsub1/K = v*omega/pi*g*r
         %either omega = 0 or bsub1 = K*v/pi*g*r
         %If omega = 0, asub1 = 0, bsub1 = qsub1/K
         %water would just be pouring in a draining out in a fixed even way
         %wheel would be motionless and not rotating (not saying whether
         %this is stable or unstable
         %If omega is not 0, bsub1 = K*v/pi*g*r = K*qsub1/(omega^2 + K^2)
         %then omega^2 = (pi*g*r*qsub1/v) - K^2
         %Two solutions +/- omega corresponding to steady roatation in
         %either direction, exist if [pi*g*r*qsub1/K^2*v > 1]
         %This dimensionless group is the Rayleigh number
        


%CODE STARTS HERE
%Parameters
g = 9.81; %gravitational acceleration (m/s^2)
R = 1.0; %radius of wheel (m)
lambda = 0.2; %leakage rate (1/s)
Q = 0.1; %water input rate (kg/s)
I0 = 1.0; %initial moment of inertia (kg*m^2)
alpha = 0.5; %axle friction
phi = 90*(pi/180); %tilt angle in degrees from radians
h = 0.01; %time step (s)
T = 400; %total simulation time (s)
omega0 = 0.51; %initial angualr velocity (rad/s)
x0 = 0.60407; %initial x position of center of mass
y0 = 1.0; %initial y position of center of mass
%What gets calculated
M = Q/lambda; %mass of water (kg)
Iw = M*R^2; %water's moment of inertia (kg*m^2)
I = I0+Iw; %total moment of inertia (kg*m^2)
a_coef = M*g*sin(phi)/I; %gravity torque factor
f_coef = alpha/I+lambda*(Iw/I); %total damping factor (the second term accounts for the rotational mass of the water leaving)
%Initial conditions and arrays
N = T/h; %number of time steps
t = zeros(1,N);
omega = zeros(1,N);
x = zeros(1,N);
y = zeros(1,N);
omega(1) = omega0;
x(1) = x0;
y(1) = y0;
t(1) = 0;

t2 = zeros(1,N); 
omega2 = zeros(1,N); 
x2 = zeros(1,N); 
y2 = zeros(1,N); 
omega2(1) = omega0 + 0.001; % small change 
x2(1) = x0; 
y2(1) = y0; 
t2(1) = 0; 

t3 = zeros(1,N); 
omega3 = zeros(1,N); 
x3 = zeros(1,N); 
y3 = zeros(1,N); 
omega3(1) = omega0 + 0.002; % small change again
x3(1) = x0; 
y3(1) = y0; 
t3(1) = 0; 


%loop
for n = 1:N-1
    domega = a_coef*x(n)-f_coef*omega(n);
    dx = omega(n)*y(n)-lambda*x(n);
    dy = -omega(n)*x(n)-lambda*y(n)+lambda*R;
    omega(n+1) = omega(n)+h*domega;
    x(n+1) = x(n)+h*dx;
    y(n+1) = y(n)+h*dy;
    t(n+1) = t(n)+h;
end
angle = cumsum(omega)*h;

for n = 1:N-1 
    domega2 = a_coef*x2(n)-f_coef*omega2(n);
    dx2 = omega2(n)*y2(n)-lambda*x2(n);
    dy2 = -omega2(n)*x2(n)-lambda*y2(n)+lambda*R;
    omega2(n+1) = omega2(n)+h*domega2;
    x2(n+1) = x2(n)+h*dx2;
    y2(n+1) = y2(n)+h*dy2;
    t2(n+1) = t2(n)+h;
end 
angle2 = cumsum(omega2) * h;

for n = 1:N-1 
    domega3 = a_coef*x3(n)-f_coef*omega3(n);
    dx3 = omega3(n)*y3(n)-lambda*x3(n);
    dy3 = -omega3(n)*x3(n)-lambda*y3(n)+lambda*R;
    omega3(n+1) = omega3(n)+h*domega3;
    x3(n+1) = x3(n)+h*dx3;
    y3(n+1) = y3(n)+h*dy3;
    t3(n+1) = t3(n)+h;
end 
angle3 = cumsum(omega3) * h;

%Plot 1: angular velocity over time
figure;
plot(t,omega);
xlabel('Time (s)');
ylabel('Angular Velocity (rad/s)');
title('Water Wheel Angular Velocity');
grid on;

%Plot 2: x and y center of mass over time
figure;
plot(t,x,t,y);
xlabel('Time (s)');
ylabel('Position');
title('Center of Mass Position');
legend('x','y');
grid on;

%Plot 3: 3D Lorenz Attractor
figure;
plot3(x,y,omega);
xlabel('x');
ylabel('y');
zlabel('omega');
title('Lorenz Attractor');
grid on;

%Plot 4: center of mass       
figure;
plot(x,y);
xlabel('x');
ylabel('y');
title('Center of Mass');
grid on;

%Plot 5: total rotation over time
figure;
plot(t,angle,'b-');
xlabel('Time (s)');
ylabel('Total Angle (rad)');
title('Wheel Rotation Over Time');
grid on;

%Plot 6: all three angles together
figure;
plot(t, angle, 'b-', t2, angle2, 'r-', t3, angle3, 'g-');
xlabel('Time (s)'); ylabel('Total Angle (rad)');
title('Chaos - Small Differences in Initial Conditions');
legend('inital_omega = 0.51', 'omega_0 = 0.511','omega_0 = 0.512');
grid on;

%Plot 7: center of mass movement over time with tracing
figure;
for n = 1:75:N
    clf;
    scatter(x(1:n), y(1:n), 2 , t(1:n), 'filled');
    colorbar;
    colormap(hsv);
    caxis([0 T]);
    hold on
    plot(x(n), y(n), 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
    xlim([-1.5 1.5]);
    ylim([-0.5 1.5]);
    axis equal;
    xlabel('x');
    ylabel('y');
    title('Live Animation Center of Mass Over Time')
    grid on;
    drawnow;
end





       
      
       

   
   
