function generateGif(uts, X_truss, ID_truss, X_beam, ID_beam, ...
    fignum, amp, filename, del_T)

    set(groot,'defaultFigureVisible','off');
    fig = figure(fignum);
    
    for i = 1:size(uts,2)
        visualizeFrame(uts(:, i), X_truss, ID_truss, X_beam, ID_beam, ...
            fig, amp)
        drawnow;
        % pause(0.01);

        frame = getframe(fig); 
        im = frame2im(frame); 
        [imind, cm] = rgb2ind(im, 256);
        if i == 1
            imwrite(imind, cm, filename, 'gif', 'Loopcount', inf);
        else 
            % real time playback
            imwrite(imind, cm, filename, 'gif', 'DelayTime', del_T, ...
                'WriteMode', 'append'); 
        end
    end
    close(fig);
end