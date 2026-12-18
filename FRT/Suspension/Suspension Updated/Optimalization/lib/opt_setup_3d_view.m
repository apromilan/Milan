function opt_setup_3d_view(ax, az_el)
%OPT_SETUP_3D_VIEW Alapertelmezett 3D kameraallapot (elolnezetbol balra + jobb oldal felem
%   forgatva: [120, 22]) es teljes egeres interakcio (forgatas, huzas/pan, nagyitas/zoom).
    if nargin < 2 || isempty(az_el)
        az_el = [120, 22];
    end
    view(ax, az_el);
    try
        ax.Interactions = [rotateInteraction, zoomInteraction];
        enableDefaultInteractivity(ax);
        tb = axtoolbar(ax, {'rotate', 'pan', 'zoomin', 'zoomout', 'restoreview'});
        tb.Visible = 'on';
    catch
    end
end
