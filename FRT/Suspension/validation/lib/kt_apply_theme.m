function kt_apply_theme(fig, is_dark)
%KT_APPLY_THEME Vilagos / sotet megjelenes egy uifigure-re (es minden gyerekere).
%   R2025a-tol a beepitett figure-temat hasznalja (theme(fig, "dark")), ami a
%   UI elemeket es a diagramokat is atszinezi. Regebbi MATLAB-on egyszeru,
%   rekurziv atszinezes tortenik.

    if isempty(fig) || ~isvalid(fig), return; end
    if is_dark, name = 'dark'; else, name = 'light'; end

    if exist('theme', 'file') && isprop(fig, 'Theme')
        try
            theme(fig, name);
            return;
        catch
        end
    end

    % --- Fallback (R2025a elott) ---
    if is_dark
        bg = [0.13 0.14 0.16]; bg2 = [0.18 0.19 0.22]; fg = [0.92 0.92 0.94]; ax_bg = [0.10 0.10 0.12];
    else
        bg = [0.94 0.94 0.94]; bg2 = [1 1 1]; fg = [0 0 0]; ax_bg = [1 1 1];
    end
    fig.Color = bg;
    objs = findall(fig);
    for k = 1:numel(objs)
        o = objs(k);
        try
            switch class(o)
                case {'matlab.ui.container.Panel', 'matlab.ui.container.Tab', 'matlab.ui.container.GridLayout'}
                    o.BackgroundColor = bg;
                    if isprop(o, 'ForegroundColor'), o.ForegroundColor = fg; end
                case {'matlab.ui.control.Label', 'matlab.ui.control.CheckBox'}
                    o.FontColor = fg;
                case {'matlab.ui.control.Table', 'matlab.ui.control.EditField', ...
                      'matlab.ui.control.NumericEditField', 'matlab.ui.control.DropDown', ...
                      'matlab.ui.control.TextArea'}
                    o.BackgroundColor = bg2; o.FontColor = fg;
                case 'matlab.ui.control.Slider'
                    o.FontColor = fg;
                case 'matlab.ui.control.UIAxes'
                    o.Color = ax_bg; o.XColor = fg; o.YColor = fg; o.ZColor = fg;
                    o.Title.Color = fg;
                    o.BackgroundColor = bg;
            end
        catch
        end
    end
end
