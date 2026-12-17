function varargout = Opt_Multilink_Rear(run_headless)
%OPT_MULTILINK_REAR Hatso Multilink kinematikai, Rocker es ARB optimalizalo.
    if nargin < 1, run_headless = false; end
    addpath(fullfile(fileparts(mfilename('fullpath')), 'lib'));
    out = opt_launch_gui('Multilink_Rear', 'Multilink', 'Rear', run_headless);
    if nargout > 0, varargout{1} = out; end
end
