function varargout = Opt_DAA_Rear(run_headless)
%OPT_DAA_REAR Hatso Double A-Arm kinematikai, Rocker es ARB optimalizalo.
    if nargin < 1, run_headless = false; end
    addpath(fullfile(fileparts(mfilename('fullpath')), 'lib'));
    out = opt_launch_gui('DAA_Rear', 'DAA', 'Rear', run_headless);
    if nargout > 0, varargout{1} = out; end
end
