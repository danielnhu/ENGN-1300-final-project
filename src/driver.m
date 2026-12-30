% ----- ------ ----- PROBLEM INPUT ----- ----- -----

% NUMBER OF ELEMENTS
nel_truss = 12;
nel_beam = 17;
nel = nel_beam + nel_truss;

% DEGREES OF FREEDOM
ndof = 18*3;
nfdof = ndof-8;
nddof = ndof - nfdof;
edof_beam = 6;
edof_truss = 4;

% ----- MATERIAL PROPERTIES -----

% YOUNG'S MODULUS (Pa)
E_truss = 200000 * 1000000 * ones(nel_truss,1);
E_beam = 36500 * 1000000 * ones(nel_beam,1);

% DENSITY (kg/m^3)
rho_truss = 8050 * ones(nel_truss,1);
rho_beam = 2400 * ones(nel_beam,1);

% TRUSS CROSS-SECTIONAL AREA (m^2)
A_truss = zeros(nel_truss,1);
A_truss(1) = 0.1094;
A_truss(2) = 0.0547;
A_truss(3) = 0.0547;
A_truss(4) = 0.0547;
A_truss(5) = 0.0547;
A_truss(6) = 0.1094;
A_truss(7) = 0.1094;
A_truss(8) = 0.0547;
A_truss(9) = 0.0547;
A_truss(10) = 0.0547;
A_truss(11) = 0.0547;
A_truss(12) = 0.1094;

% TRUSS CROSS-SECTIONAL AREA (m^2)
A_beam = zeros(nel_beam,1);
A_beam(1) = 5.20;
A_beam(2) = 5.20;
A_beam(3) = 5.20;
A_beam(4) = 5.20;
A_beam(5) = 5.20;
A_beam(6) = 5.20;
A_beam(7) = 5.20;
A_beam(8) = 5.20;
A_beam(9) = 5.20;
A_beam(10) = 5.20;
A_beam(11) = 5.20;
A_beam(12) = 5.20;
A_beam(13) = 5.20;
A_beam(14) = 27.3397;
A_beam(15) = 27.3397;
A_beam(16) = 27.3397;
A_beam(17) = 27.3397;

% BEAM MOMENT OF INERTIA (m^4)
I_beam = zeros(nel_beam,1);
I_beam(1) = 0.49;
I_beam(2) = 0.49;
I_beam(3) = 0.49;
I_beam(4) = 0.49;
I_beam(5) = 0.49;
I_beam(6) = 0.49;
I_beam(7) = 0.49;
I_beam(8) = 0.49;
I_beam(9) = 0.49;
I_beam(10) = 0.49;
I_beam(11) = 0.49;
I_beam(12) = 0.49;
I_beam(13) = 0.49;
I_beam(14) = 41.4367;
I_beam(15) = 41.4367;
I_beam(16) = 41.4367;
I_beam(17) = 41.4367;

% ----- STRUCTURE SETUP -----

% TRUSS COORDINATES (m)
X_truss = zeros(nel_truss,4);
X_truss(1,:) = [0, 0, 93, 51];
X_truss(2,:) = [31, 0, 93, 51];
X_truss(3,:) = [62, 0, 93, 51];
X_truss(4,:) = [124, 0, 93, 51];
X_truss(5,:) = [155, 0, 93, 51];
X_truss(6,:) = [186, 0, 93, 51];
X_truss(7,:) = [217, 0, 310, 51];
X_truss(8,:) = [248, 0, 310, 51];
X_truss(9,:) = [279, 0, 310, 51];
X_truss(10,:) = [341, 0, 310, 51];
X_truss(11,:) = [372, 0, 310, 51];
X_truss(12,:) = [403, 0, 310, 51];

% BEAM COORDINATES (m)
X_beam = zeros(nel_beam,4);
X_beam(1,:) = [0, 0, 31, 0];
X_beam(2,:) = [31, 0, 62, 0];
X_beam(3,:) = [62, 0, 93, 0];
X_beam(4,:) = [93, 0, 124, 0];
X_beam(5,:) = [124, 0, 155, 0];
X_beam(6,:) = [155, 0, 186, 0];
X_beam(7,:) = [186, 0, 217, 0];
X_beam(8,:) = [217, 0, 248, 0];
X_beam(9,:) = [248, 0, 279, 0];
X_beam(10,:) = [279, 0, 310, 0];
X_beam(11,:) = [310, 0, 341, 0];
X_beam(12,:) = [341, 0, 372, 0];
X_beam(13,:) = [372, 0, 403, 0];
X_beam(14,:) = [93, 51, 93, 0];
X_beam(15,:) = [310, 51, 310, 0];
X_beam(16,:) = [93, 0, 93, -30];
X_beam(17,:) = [310, 0, 310, -30];

% TRUSS ID ARRAY
ID_truss = ones(nel_truss, edof_truss);
ID_truss(1,:) = [1, 53, 41, 42];
ID_truss(2,:) = [3, 4, 41, 42];
ID_truss(3,:) = [6, 7, 41, 42];
ID_truss(4,:) = [12, 13, 41, 42];
ID_truss(5,:) = [15, 16, 41, 42];
ID_truss(6,:) = [18, 19, 41, 42];
ID_truss(7,:) = [21, 22, 44, 45];
ID_truss(8,:) = [24, 25, 44, 45];
ID_truss(9,:) = [27, 28, 44, 45];
ID_truss(10,:) = [33, 34, 44, 45];
ID_truss(11,:) = [36, 37, 44, 45];
ID_truss(12,:) = [39, 54, 44, 45];

% BEAM ID ARRAY
ID_beam = ones(nel_beam, edof_beam);
ID_beam(1,:) = [1, 53, 2, 3, 4, 5];
ID_beam(2,:) = [3, 4, 5, 6, 7, 8];
ID_beam(3,:) = [6, 7, 8, 9, 10, 11];
ID_beam(4,:) = [9, 10, 11, 12, 13, 14];
ID_beam(5,:) = [12, 13, 14, 15, 16, 17];
ID_beam(6,:) = [15, 16, 17, 18, 19, 20];
ID_beam(7,:) = [18, 19, 20, 21, 22, 23];
ID_beam(8,:) = [21, 22, 23, 24, 25, 26];
ID_beam(9,:) = [24, 25, 26, 27, 28, 29];
ID_beam(10,:) = [27, 28, 29, 30, 31, 32];
ID_beam(11,:) = [30, 31, 32, 33, 34, 35];
ID_beam(12,:) = [33, 34, 35, 36, 37, 38];
ID_beam(13,:) = [36, 37, 38, 39, 54, 40];
ID_beam(14,:) = [41, 42, 43, 9, 10, 11];
ID_beam(15,:) = [44, 45, 46, 30, 31, 32];
ID_beam(16,:) = [9, 10, 11, 47, 48, 49];
ID_beam(17,:) = [30, 31, 32, 50, 51, 52];

% ----- PRESCIBED LOADS AND DISPLACEMENTS -----

% TRUSS PRETENSIONING (N)
f0 = zeros(nel_truss,1); 
f0(1) = 7528.46;
f0(2) = 7522.12;
f0(3) = 5896.61;
f0(4) = 5896.61;
f0(5) = 7522.12;
f0(6) = 7528.46;
f0(7) = 7528.46;
f0(8) = 7522.12;
f0(9) = 5896.61;
f0(10) = 5896.61;
f0(11) = 7522.12;
f0(12) = 7528.46;
f0 = f0 * 1000;

% BEAM TRANSVERSE DISTRIBUTED LOAD (N/m)
w = zeros(nel_beam, 1);
w(1) = -127.4;
w(2) = -127.4;
w(3) = -127.4;
w(4) = -127.4;
w(5) = -127.4;
w(6) = -127.4;
w(7) = -127.4;
w(8) = -127.4;
w(9) = -127.4;
w(10) = -127.4;
w(11) = -127.4;
w(12) = -127.4;
w(13) = -127.4;
w = w * 1000;

% APPLIED EXTERNAL POINT FORCES
P = zeros(ndof, 1);
% only change Pf = 1 through nfdof.

% PRESCRIBED DISPLACEMENTS
u = zeros(ndof, 1);
% only change ud = nfdof+1 through ndof.

% ----- ----- ----- PART 1: STATIC SOLVER ----- ----- -----

% visualizing the undeformed structure
flagVisualizeUndeformed = 0;
if flagVisualizeUndeformed == 1
    visualizeUndeformed(X_truss, X_beam, 1)
end

% global stiffness matrix, end node forces from distributed loads
[K, P0] = calculateStiffnessMatrix(ndof, X_truss, E_truss, A_truss, ...
    ID_truss, X_beam, E_beam, I_beam, A_beam, ID_beam, f0, w);

% static solution
[u, P] = calculateDisplacement(K, u, P, P0, ndof, nfdof);

% OUTPUT #1: STRUCTURE DISPLACED CONFIGURATION
flagVisualizeDeformed = 1;
amplificationFactor = 100.0;
% visualize the deformed structure
if flagVisualizeDeformed == 1
    visualizeDeformed(X_truss, ID_truss, X_beam, ID_beam, ...
        u, amplificationFactor, 2); 
end

% OUTPUT #2: SUPPORT REACTIONS

flagSupportReactions = 1;
if flagSupportReactions == 1
    disp('Support reaction at D:');
    fprintf('   %.3e N in x direction\n', P(47));
    fprintf('   %.3e N in y direction\n', P(48));
    fprintf('   %.3e N-m CCW moment\n', P(49));
    
    disp('Support reaction at K:');
    fprintf('   %.3e N in x direction\n', P(50));
    fprintf('   %.3e N in y direction\n', P(51));
    fprintf('   %.3e N-m CCW moment\n', P(52));
    
    disp('Support reaction at A:');
    fprintf('   %.3e N in y direction\n', P(53));
    
    disp('Support reaction at N:');
    fprintf('   %.3e N in y direction\n', P(54));
end

% ----- ----- ----- PART 2: KINEMATICS ----- ----- -----

rho_inf = 0.5;
T_max = 40.0; % s
del_T = 0.02; % s

[Mc, Ml] = calculateMassMatrix(ndof, X_truss, rho_truss, A_truss, ...
    ID_truss, X_beam, rho_beam, A_beam, ID_beam);

Mff = Mc(1:nfdof, 1:nfdof);
Mfd = Mc(1:nfdof, nfdof+1:ndof);

% algorithm constants
a_m = (2 - rho_inf) / (1 + rho_inf);
a_f = 1 / (1 + rho_inf);
gam = 1/2 + a_m - a_f;
b = 1/4 * (1 + a_m - a_f)^2;

aData = readmatrix('forcingAcc.txt');
vData = readmatrix('forcingVel.txt');
uData = readmatrix('forcingDisp.txt');

% reading from data
function out = fromData(t, data)
    Nh = ceil(t / 0.02);
    Nl = floor(t / 0.02);

    if Nh == Nl
        % custom for the case of this data
        out = data(Nh) * [0; 1; 0; 0; 1; 0; 0; 0];
    else
        % linear interpolation
        factor = (t / 0.02) - Nh;
        out = (factor * data(Nh) + (1 - factor) * ...
            data(Nl)) * [0; 1; 0; 0; 1; 0; 0; 0];
    end
end

adData = @(x) fromData(x, aData);
vdData = @(x) fromData(x, vData);
udData = @(x) fromData(x, uData);

% solution
[uts_c, ~, ats_c] = timeIntegrator(nfdof, K, Mc, u, udData, vdData, ...
    adData, rho_inf, T_max, del_T);
[uts_l, ~, ats_l] = timeIntegrator(nfdof, K, Ml, u, udData, vdData, ...
    adData, rho_inf, T_max, del_T);

% OUTPUT #3: BRIDGE DISPLACEMENT ANIMATION
flagVisualizeAnimation = 1;
amplificationFactor = 5.0;
if flagVisualizeAnimation == 1
    generateGif(uts_c, X_truss, ID_truss, X_beam, ID_beam, 3, ...
        amplificationFactor, 'animationConsistent.gif', del_T);
    generateGif(uts_l, X_truss, ID_truss, X_beam, ID_beam, 4, ...
       amplificationFactor, 'animationLumped.gif', del_T);
end

% OUTPUT #4: ACCELERATION PLOTS FOR D AND K NODES

flagPlots = 1;
if flagPlots == 1
    reduct = 10;
    ats_cr = zeros(ndof, 2001-reduct);
    ats_lr = zeros(ndof, 2001-reduct);
    for i = 1:2001-reduct
        ats_cr(:, i) = (uts_c(:, i+reduct) - uts_c(:, i)) / (reduct * del_T);
        ats_lr(:, i) = (uts_l(:, i+reduct) - uts_l(:, i)) / (reduct * del_T);
    end

    figure(5);
    clf;
    hold on;
    plot(0.02 * (0:2000-reduct), ats_cr(10, :), 'b');
    plot(0.02 * (0:2000-reduct), ats_lr(10, :), 'r');
    hold off;
    
    grid on;
    theme("light");
    xlabel("time (s)");
    ylabel("acceleration (m/s^2)");
    
    legend("using M_c", "using M_l")
    title("y-acceleration at nodes D and K");
    
    % OUTPUT #5: SUPPORT REACTION PLOTS
    Pts_c = (K * uts_c + P0);
    Pts_l = (K * uts_l + P0);
    
    % x and y components at Q (and R)
    figure(6);
    clf;
    hold on;
    plot(0.02 * (0:2000), Pts_c(47, :) / 10^6, 'b');
    plot(0.02 * (0:2000), Pts_l(47, :) / 10^6, 'r');
    hold off;
    
    grid on;
    theme("light");
    xlabel("time (s)");
    ylabel("force (MN)");
    
    legend("using M_c", "using M_l");
    title("x-component of support reaction at node Q (and R)");
    
    % y components at Q (and R)
    figure(7);
    clf;
    hold on;
    plot(0.02 * (0:2000), Pts_c(48, :) / 10^6, 'b');
    plot(0.02 * (0:2000), Pts_l(48, :) / 10^6, 'r');
    hold off;
    
    grid on;
    theme("light");
    xlabel("time (s)");
    ylabel("force (MN)");
    
    legend("using M_c", "using M_l");
    title("y-component of support reaction at node Q (and R)");
    
    % moment at Q (and R)
    figure(8);
    clf;
    hold on;
    plot(0.02 * (0:2000), Pts_c(49, :) / 10^6, 'b');
    plot(0.02 * (0:2000), Pts_l(49, :) / 10^6, 'r');
    hold off;
    
    grid on;
    theme("light");
    xlabel("time (s)");
    ylabel("force (MN-m)");
    
    legend("using M_c", "using M_l");
    title("moment reaction at node Q (and R)");
    
    % y-reaction at A (and N)
    figure(9);
    clf;
    hold on;
    plot(0.02 * (0:2000), Pts_c(53, :) / 10^6, 'b');
    plot(0.02 * (0:2000), Pts_l(53, :) / 10^6, 'r');
    hold off;
    
    grid on;
    theme("light");
    xlabel("time (s)");
    ylabel("force (MN-m)");
    
    legend("using M_c", "using M_l");
    title("support reaction in the y-direction at node A (and N)");
end
