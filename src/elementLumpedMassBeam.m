% X: global coordinates of the nodes (4 x 1)
% rho: density
% A: Cross-sectional area
function m = elementLumpedMassBeam(X, rho, A)
    L = sqrt((X(3) - X(1))^2 + (X(4) - X(2))^2);
    c = (X(3) - X(1)) / L; % cos
    s = (X(4) - X(2)) / L; % sin

    M = rho * A * L;
    ROT = [c, s, 0,  0, 0, 0
          -s, c, 0,  0, 0, 0
           0, 0, 1,  0, 0, 0
           0, 0, 0,  c, s, 0
           0, 0, 0, -s, c, 0
           0, 0, 0,  0, 0, 1];

    m_prime = [M/2, 0,   0,         0,   0,   0;
               0,   M/2, 0,         0,   0,   0;
               0,   0,   M*L^2/420, 0,   0,   0;
               0,   0,   0,         M/2, 0,   0;
               0,   0,   0,         0,   M/2, 0;
               0,   0,   0,         0,   0,   M*L^2/420];

    m = ROT' * m_prime * ROT;
end