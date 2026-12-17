function p = sd_paths()
%SD_PATHS A Suspension 2027 App mappaszerkezete (verziozott Inputs, Output, lib).
%   A Motion Ratio Excel fajlok neve es formatuma 100%-ban megegyezik az
%   Optimalization/Inputs/Targets mappaban hasznalt Rocker/ARB celgorbekkel.

    p.lib        = fileparts(mfilename('fullpath'));
    p.root       = fileparts(p.lib);
    p.inputs     = fullfile(p.root, 'Inputs');
    p.mr_dir     = fullfile(p.inputs, 'MotionRatios');
    p.veh_dir    = fullfile(p.inputs, 'Vehicle');
    p.damper_dir = fullfile(p.inputs, 'Dampers');
    p.output     = fullfile(p.root, 'Output');

    % Testver Optimalization mappa (NEM a legacy Suspension Optimization, Curve Fitting!)
    p.opt_targets_dir = fullfile(fileparts(p.root), 'Optimalization', 'Inputs', 'Targets');

    dirs = {p.inputs, p.mr_dir, p.veh_dir, p.damper_dir, p.output};
    for k = 1:numel(dirs)
        if ~exist(dirs{k}, 'dir')
            mkdir(dirs{k});
        end
    end
end
