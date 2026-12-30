% time integration scheme for the driver.
function [uts, vts, ats] = timeIntegrator(nfdof, K, M, u, udData, ...
    vdData, adData, rho_inf, T_max, del_T)
    ndof = size(K, 1);

    % algorithm constants
    a_m = (2 - rho_inf) / (1 + rho_inf);
    a_f = 1 / (1 + rho_inf);
    gam = 1/2 + a_m - a_f;
    b = 1/4 * (1 + a_m - a_f)^2;

    Kff = K(1:nfdof, 1:nfdof);
    Kfd = K(1:nfdof, nfdof+1:ndof);
    Mff = M(1:nfdof, 1:nfdof);
    Mfd = M(1:nfdof, nfdof+1:ndof);

    N = ceil(T_max / del_T);
    uts = zeros(ndof, N + 1);
    vts = zeros(ndof, N + 1);
    ats = zeros(ndof, N + 1);
    uts(:, 1) = u;

    Z = inv(a_m .* Mff + a_f * b * del_T^2 .* Kff);

    % populating ud/vd/ad across all times in uts/vts/ats
    for ind = 2:N+1
        uts(nfdof+1:ndof, ind) = udData((ind - 1) * del_T);
        vts(nfdof+1:ndof, ind) = vdData((ind - 1) * del_T);
        ats(nfdof+1:ndof, ind) = adData((ind - 1) * del_T);
    end

    for ind = 2:N+1
        % predictor stage
        ap = (gam-1)/gam .* ats(1:nfdof, ind-1);
        vp = vts(1:nfdof, ind-1);
        up = uts(1:nfdof, ind-1) + del_T * vts(1:nfdof, ind-1) + ...
            (del_T)^2/2 * ((1 - 2*b) .* ats(1:nfdof, ind-1) + 2*b .* ap);
        
        % precompute for corrector stage
        afam = (1 - a_m) * ats(1:nfdof, ind-1) + a_m .* ap;
        ufaf = (1 - a_f) * uts(1:nfdof, ind-1) + a_f .* up;
        adam = (1 - a_m) * ats(nfdof+1:ndof, ind-1) + ...
            a_m .* ats(nfdof+1:ndof, ind);
        udaf = (1 - a_f) * uts(nfdof+1:ndof, ind-1) + ...
            a_f .* uts(nfdof+1:ndof, ind);
        
        % corrector stage
        adj = -Z * (Mff*afam + Kff*ufaf + Mfd*adam + Kfd*udaf);
        % update values
        ats(1:nfdof, ind) = ap + adj;
        vts(1:nfdof, ind) = vp + gam * del_T * adj;
        uts(1:nfdof, ind) = up + b * (del_T)^2 * adj;
    end
end