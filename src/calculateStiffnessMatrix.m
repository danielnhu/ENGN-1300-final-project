% finding the stiffness matrix and end node forces
function [K, Pf0] = calculateStiffnessMatrix(ndof, X_truss, E_truss, ...
    A_truss, ID_truss, X_beam, E_beam, I_beam, A_beam, ID_beam, f0, w)
    K = zeros(ndof, ndof);
    Pf0 = zeros(ndof, 1);

    % Assemble truss elements
    for e = 1:size(X_truss, 1)
        [ke_truss, fe_truss] = elementStiffnessTruss(X_truss(e, :), ...
            E_truss(e, 1), A_truss(e, 1), f0(e, 1));
        for i = 1:4
            for j = 1:4
                K(ID_truss(e, i), ID_truss(e, j)) = ...
                    K(ID_truss(e, i), ID_truss(e, j)) + ke_truss(i, j);
            end
            Pf0(ID_truss(e, i), 1) = Pf0(ID_truss(e, i), 1) + fe_truss(i, 1);
        end
    end
    
    % Assemble beam elements
    for e = 1:size(X_beam, 1)
        [ke_beam, fe_beam] = elementStiffnessBeam(X_beam(e, :), ...
            E_beam(e, 1), I_beam(e, 1), A_beam(e, 1), [0, w(e, 1)]);
        for i = 1:6
            for j = 1:6
                K(ID_beam(e, i), ID_beam(e, j)) = ...
                    K(ID_beam(e, i), ID_beam(e, j)) + ke_beam(i, j);
            end
            Pf0(ID_beam(e, i), 1) = Pf0(ID_beam(e, i), 1) + fe_beam(i, 1);
        end
    end
end