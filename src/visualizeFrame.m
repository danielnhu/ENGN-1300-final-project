% generating one frame of the gif
function visualizeFrame(u, X_truss, ID_truss, X_beam, ID_beam, fig, amp)
    % calculate displacements first
    X_truss_def = zeros(size(X_truss, 1), 4);
    X_beam_def = zeros(size(X_beam, 1), 4);
    
    % Truss displacements
    for ele = 1:size(X_truss, 1)
        for i = 1:4
            X_truss_def(ele, i) = X_truss(ele, i) + ...
                amp * u(ID_truss(ele, i));
        end
    end
    % Beam displacements
    ind = [1, 2, 4, 5];
    for ele = 1:size(X_beam, 1)
        for i = 1:4
            X_beam_def(ele, i) = X_beam(ele, i) + ...
                amp * u(ID_beam(ele, ind(i)));
        end
    end

    % plotting
    figure(fig);
    clf;

    hold on;
    for ele = 1:size(X_truss, 1)
        plot([X_truss(ele, 1), X_truss(ele, 3)], ...
            [X_truss(ele, 2), X_truss(ele, 4)], '--b');
        plot([X_truss_def(ele, 1), X_truss_def(ele, 3)], ...
            [X_truss_def(ele, 2), X_truss_def(ele, 4)], 'k', ...
            'LineWidth', 1.5);
    end
    for ele = 1:size(X_beam, 1)
        plot([X_beam(ele, 1), X_beam(ele, 3)], ...
            [X_beam(ele, 2), X_beam(ele, 4)], '--c');
        plot([X_beam_def(ele, 1), X_beam_def(ele, 3)], ...
            [X_beam_def(ele, 2), X_beam_def(ele, 4)], 'k', ...
            'LineWidth', 1.5);
    end

    % MANUALLY DETERMINED; DEPENDS ON STRUCTURE
    xlim([-100 500]) 
    ylim([-50 100])
    
    grid on;
    theme('light');
    title(['Deformed Structure: Amp factor = ', num2str(amp)]);
    xlabel('Global X');
    ylabel('Global Y');
end