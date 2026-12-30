% finding the consistent and lumped mass matrices
function [c, l] = calculateMassMatrix(ndof, X_truss, ...
    rho_truss, A_truss, ID_truss, X_beam, rho_beam, A_beam, ID_beam)
    c = zeros(ndof, ndof);
    l = zeros(ndof, ndof);

    % Assemble truss elements
    for e = 1:size(X_truss, 1)
        Mc_ele = elementConsistentMassTruss(X_truss(e, :), ...
            rho_truss(e, 1), A_truss(e, 1));
        Ml_ele = elementLumpedMassTruss(X_truss(e, :), ...
            rho_truss(e, 1), A_truss(e, 1));
        for i = 1:4
            for j = 1:4
                c(ID_truss(e, i), ID_truss(e, j)) = ...
                    c(ID_truss(e, i), ID_truss(e, j)) + Mc_ele(i, j);
                l(ID_truss(e, i), ID_truss(e, j)) = ...
                    l(ID_truss(e, i), ID_truss(e, j)) + Ml_ele(i, j);
            end
        end
    end

    % Assemble beam elements
    for e = 1:size(X_beam, 1)
        Mc_ele = elementConsistentMassBeam(X_beam(e, :), ...
            rho_beam(e, 1), A_beam(e, 1));
        Ml_ele = elementLumpedMassBeam(X_beam(e, :), ...
            rho_beam(e, 1), A_beam(e, 1));
        for i = 1:6
            for j = 1:6
                c(ID_beam(e, i), ID_beam(e, j)) = ...
                    c(ID_beam(e, i), ID_beam(e, j)) + Mc_ele(i, j);
                l(ID_beam(e, i), ID_beam(e, j)) = ...
                    l(ID_beam(e, i), ID_beam(e, j)) + Ml_ele(i, j);
            end
        end
    end
end