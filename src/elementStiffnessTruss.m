% X: global coordinates of the nodes (4 x 1)
% E: Young's modulus
% A: cross-sectional area
% f0: initial tensioning (positive is pre-tension, negative is pre-compr)
function [ke, fe] = elementStiffnessTruss(X, E, A, f0)
    L = sqrt((X(3) - X(1))^2 + (X(4) - X(2))^2);
    c = (X(3) - X(1)) / L; % cos
    s = (X(4) - X(2)) / L; % sin

    ke = E*A/L * [c^2,  c*s, -c^2, -c*s
                  c*s,  s^2, -c*s, -s^2
                 -c^2, -c*s,  c^2,  c*s
                 -c*s, -s^2,  c*s,  s^2];

    fe = f0 * [-c; -s; c; s];
end
% ke: element global stiffness matrix (4 x 4)
% fe: element fixed end forces (4 x 1)
