function p = kt_paths()
%KT_PATHS A KinematicTools mappaszerkezete (Inputs/Points, Inputs/ARB, Inputs/Rocker, Output, lib).

    p.lib        = fileparts(mfilename('fullpath'));
    p.root       = fileparts(p.lib);
    p.inputs     = fullfile(p.root, 'Inputs');
    p.points_dir = fullfile(p.inputs, 'Points');
    p.arb_dir    = fullfile(p.inputs, 'ARB');
    p.rocker_dir = fullfile(p.inputs, 'Rocker');
    p.output     = fullfile(p.root, 'Output');

    dirs = {p.inputs, p.points_dir, p.arb_dir, p.rocker_dir, p.output};
    for k = 1:numel(dirs)
        if ~exist(dirs{k}, 'dir')
            mkdir(dirs{k});
        end
    end
end
