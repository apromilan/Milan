function varargout = Opt_DAA_Front(run_headless)
%OPT_DAA_FRONT Elso Double A-Arm kinematikai, Rocker es ARB optimalizalo.
    if nargin < 1, run_headless = false; end
    addpath(fullfile(fileparts(mfilename('fullpath')), 'lib'));
    out = opt_launch_gui('DAA_Front', 'DAA', 'Front', run_headless);
    if nargout > 0, varargout{1} = out; end
end
