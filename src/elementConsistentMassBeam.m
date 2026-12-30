% X: global coordinates of the nodes (4 x 1)
% rho: density
% A: Cross-sectional area
function m = elementConsistentMassBeam(X, rho, A)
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

    m_prime = [M/3, 0,           0,          M/6, 0,           0;
               0,   13*M/35,     11*M*L/210, 0,   9*M/70,     -13*M*L/420;
               0,   11*M*L/210,  M*L^2/105,  0,   13*M*L/420, -M*L^2/140;
               M/6, 0,           0,          M/3, 0,           0;
               0,   9*M/70,      13*M*L/420, 0,   13*M/35,    -11*M*L/210;
               0,  -13*M*L/420, -M*L^2/140,  0,  -11*M*L/210,  M*L^2/105];
    m = ROT' * m_prime * ROT;
end