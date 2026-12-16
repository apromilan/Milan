function fig = View_Results()
%VIEW_RESULTS Az Output mappaban levo verziozott .mat eredmenyfaljok megjelenitoje.

    root_dir = fileparts(mfilename('fullpath'));
    addpath(fullfile(root_dir, 'lib'));
    fig = kt_results_viewer();
    if nargout == 0, clear fig; end
end
