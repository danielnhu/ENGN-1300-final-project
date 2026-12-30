% X: global coordinates of the nodes (4 x 1)
% rho: density
% A: Cross-sectional area
function m = elementConsistentMassTruss(X, rho, A)
    L = sqrt((X(3) - X(1))^2 + (X(4) - X(2))^2);
    c = (X(3) - X(1)) / L; % cos
    s = (X(4) - X(2)) / L; % sin

    M = rho * A * L;
    ROT = [c, s,  0, 0
          -s, c,  0, 0
           0, 0,  c, s
           0, 0, -s, c];

    m_prime = [M/3, 0,   M/6, 0;
               0,   M/3, 0,   M/6;
               M/6, 0,   M/3, 0;
               0,   M/6, 0,   M/3];

    m = ROT' * m_prime * ROT;
end