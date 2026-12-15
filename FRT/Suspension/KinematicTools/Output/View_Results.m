function fig = View_Results()
%VIEW_RESULTS Az Output mappaban levo verziozott .mat eredmenyfaljok megjelenitoje.
%   Futtasd kozvetlenul az Output mappabol: kivalaszthatod a .mat verziokat
%   egy legordulo menubol es tobb oldalas figure-ben nezheted az osszes eredmenyt.

    out_dir  = fileparts(mfilename('fullpath'));
    root_dir = fileparts(out_dir);
    addpath(fullfile(root_dir, 'lib'));
    fig = kt_results_viewer();
    if nargout == 0, clear fig; end
end
