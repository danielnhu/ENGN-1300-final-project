% visualize the deformed configuration
function visualizeDeformed(X_truss, ID_truss, X_beam, ID_beam, u, ...
    ampFactor, fignum)
    % calculate displacements first
    X_truss_def = zeros(size(X_truss, 1), 4);
    X_beam_def = zeros(size(X_beam, 1), 4);

    % Truss displacements
    for ele = 1:size(X_truss, 1)
        for i = 1:4
            X_truss_def(ele,i) = X_truss(ele,i) + ampFactor * ...
                u(ID_truss(ele,i), 1);
        end
    end
    % Beam displacements
    ind = [1, 2, 4, 5];
    for ele = 1:size(X_beam, 1)
        for i = 1:4
            X_beam_def(ele, i) = X_beam(ele, i) + ampFactor * ...
                u(ID_beam(ele, ind(i)), 1);
        end
    end

    % plotting
    figure(fignum);
    clf;
    
    hold on;
    for ele = 1:size(X_truss, 1)
        p1 = plot([X_truss(ele, 1), X_truss(ele, 3)], ...
            [X_truss(ele, 2), X_truss(ele, 4)], '--b');
        p2 = plot([X_truss_def(ele, 1), X_truss_def(ele, 3)], ...
            [X_truss_def(ele, 2), X_truss_def(ele, 4)], 'k', ...
            'LineWidth', 1.5);
        legend([p1, p2],'Undeformed','Deformed');
    end

    for ele=1:size(X_beam, 1)
        p1 = plot([X_beam(ele, 1), X_beam(ele, 3)], ...
            [X_beam(ele, 2), X_beam(ele, 4)], '--c');
        p2 = plot([X_beam_def(ele, 1), X_beam_def(ele, 3)], ...
            [X_beam_def(ele, 2), X_beam_def(ele, 4)], 'k', ...
            'LineWidth', 1.5);
        legend([p1, p2],'Undeformed','Deformed');
    end
    hold off;

    grid on;
    theme('light');
    title(['Deformed Structure: Amp factor = ', num2str(ampFactor)]);
    xlabel('Global X');
    ylabel('Global Y');
end
