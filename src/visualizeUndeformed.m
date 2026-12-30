% visualize the undeformed configuration
function visualizeUndeformed(X_truss, X_beam, fignum)
    figure(fignum);
    clf;
    
    hold on;
    for ele = 1:size(X_truss, 1)
        p1 = [X_truss(ele, 1), X_truss(ele, 2)];
        p2 = [X_truss(ele, 3), X_truss(ele, 4)];
        dp = p2 - p1;

        q = quiver(p1(1), p1(2), dp(1), dp(2), 0);
        q.LineStyle = '-';
        q.Color = 'blue';
        q.AlignVertexCenters = 'on';
        
        text(p1(1), p1(2), sprintf('Node (%.0f, %.0f)', p1));
        text(p2(1), p2(2), sprintf('Node (%.0f, %.0f)', p2));
        text((p1(1) + p2(1)) * 0.5, (p1(2) + p2(2)) * 0.5, ...
            sprintf('Truss %.0f', ele));
    end

    for ele=1:size(X_beam, 1)
        p1 = [X_beam(ele,1), X_beam(ele,2)];
        p2 = [X_beam(ele,3), X_beam(ele,4)];
        dp = p2 - p1;

        q = quiver(p1(1), p1(2), dp(1), dp(2), 0);
        q.LineStyle = '-';
        q.Color = 'blue';
        q.AlignVertexCenters = 'on';

        text(p1(1), p1(2), sprintf('Node: (%.0f, %.0f)', p1));
        text(p2(1), p2(2), sprintf('Node: (%.0f, %.0f)', p2));
        text((p1(1) + p2(1)) * 0.5, (p1(2) + p2(2)) * 0.5, ...
            sprintf('Beam: %.0f ', ele));
    end
    hold off;

    grid on;
    theme('light');
    title('Undeformed Structure');
    xlabel('Global X');
    ylabel('Global Y');
end