% X: global coordinates of the nodes (4 x 1)
% E: Young's modulus
% I: Moment of inertia
% A: cross-sectional area
% w: [w_x, w_y] distributed load (2 x 1)
function [ke, fe] = elementStiffnessBeam(X, E, I, A, w)
    L = sqrt((X(3) - X(1))^2 + (X(4) - X(2))^2);
    c = (X(3) - X(1)) / L; % cos
    s = (X(4) - X(2)) / L; % sin

    EA = E * A;
    EI = E * I;
    ROT = [c, s, 0,  0, 0, 0
          -s, c, 0,  0, 0, 0
           0, 0, 1,  0, 0, 0
           0, 0, 0,  c, s, 0
           0, 0, 0, -s, c, 0
           0, 0, 0,  0, 0, 1];

    kprime = [EA/L, 0,         0,        -EA/L,  0,          0
              0,   12*EI/L^3,  6*EI/L^2,  0,    -12*EI/L^3,  6*EI/L^2
              0,   6*EI/L^2,   4*EI/L,    0,    -6*EI/L^2,   2*EI/L
             -EA/L, 0,         0,         EA/L,  0,          0
              0,  -12*EI/L^3, -6*EI/L^2,  0,     12*EI/L^3, -6*EI/L^2
              0,   6*EI/L^2,   2*EI/L,    0,    -6*EI/L^2,   4*EI/L];
    
    ke = ROT' * kprime * ROT;

    % end node forces
    wp = [c, s; -s, c] * w';
    fe = [-wp(1)*L/2, -wp(2)*L/2, -wp(2)*L^2/12, -wp(1)*L/2, -wp(2)*L/2, wp(2)*L^2/12] * ROT;
    fe = fe';
end
% ke: element global stiffness matrix (6 x 6)
% e: element fixed end forces (6 x 1)
