% finding the displacement and reaction forces
function [u, P] = calculateDisplacement(K, u, P, Pf0, ndof, nfdof)
    Kff = K(1:nfdof, 1:nfdof);
    Kfd = K(1:nfdof, nfdof+1:ndof);
    Kdf = K(nfdof+1:ndof, 1:nfdof);
    Kdd = K(nfdof+1:ndof, nfdof+1:ndof);
    
    Pf0f = Pf0(1:nfdof, 1);
    Pf0d = Pf0(nfdof+1:ndof, 1);

    % partially known information
    Pf = P(1:nfdof, 1);
    ud = u(nfdof + 1:ndof, 1);

    % matrix solution
    uf = Kff \ (Pf - Pf0f - Kfd*ud);
    Pd = Kdf*uf + Kdd*ud + Pf0d;

    u = [uf; ud];
    P = [Pf; Pd];
end