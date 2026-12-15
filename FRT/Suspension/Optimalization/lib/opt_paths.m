function p = opt_paths()
%OPT_PATHS Az Optimalization mappaszerkezete (Inputs/Points, Rocker, ARB, Targets, Output, lib).

    p.lib         = fileparts(mfilename('fullpath'));
    p.root        = fileparts(p.lib);
    p.inputs      = fullfile(p.root, 'Inputs');
    p.points_dir  = fullfile(p.inputs, 'Points');
    p.rocker_dir  = fullfile(p.inputs, 'Rocker');
    p.arb_dir     = fullfile(p.inputs, 'ARB');
    p.targets_dir = fullfile(p.inputs, 'Targets');
    p.output      = fullfile(p.root, 'Output');

    dirs = {p.inputs, p.points_dir, p.rocker_dir, p.arb_dir, p.targets_dir, p.output};
    for k = 1:numel(dirs)
        if ~exist(dirs{k}, 'dir')
            mkdir(dirs{k});
        end
    end

    kt_lib = fullfile(fileparts(p.root), 'KinematicTools', 'lib');
    if exist(kt_lib, 'dir')
        addpath(kt_lib);
    end
end
