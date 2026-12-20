function [out_fcn, get_meta] = opt_make_output_fcn(progress_cb)
%OPT_MAKE_OUTPUT_FCN Kozos fmincon OutputFcn (stop_opt.txt + GUI Stop + elo iteracio naplo).

    meta = struct('stopped', false, 'iterations', 0, 'funccount', 0, ...
        'constrviolation', 0, 'firstorderopt', 0, 'stepsize', 0, 'log_lines', {{}});

    out_fcn = @output_cb;
    get_meta = @get_meta_fn;

    function m = get_meta_fn()
        m = meta;
    end

    function stop = output_cb(~, optimValues, state)
        stop = false;

        if strcmp(state, 'iter') || strcmp(state, 'init')
            meta.iterations      = optimValues.iteration;
            meta.funccount       = optimValues.funccount;
            meta.constrviolation = optimValues.constrviolation;
            meta.firstorderopt   = optimValues.firstorderopt;
            meta.stepsize        = optimValues.stepsize;

            line = sprintf('%4d   %6d   %12.3f   %10.3e   %10.3e   %10.3e', ...
                optimValues.iteration, optimValues.funccount, optimValues.fval, ...
                optimValues.constrviolation, optimValues.firstorderopt, optimValues.stepsize);
            meta.log_lines{end+1} = line;

            if nargin >= 1 && ~isempty(progress_cb)
                info = struct( ...
                    'state',           state, ...
                    'iteration',       optimValues.iteration, ...
                    'funccount',       optimValues.funccount, ...
                    'fval',            optimValues.fval, ...
                    'constrviolation', optimValues.constrviolation, ...
                    'firstorderopt',   optimValues.firstorderopt, ...
                    'stepsize',        optimValues.stepsize, ...
                    'line',            line);
                try
                    progress_cb(info);
                catch
                end
            end
        end

        drawnow;

        if exist('stop_opt.txt', 'file') == 2
            stop = true;
            meta.stopped = true;
            return;
        end
        flag = getappdata(0, 'OPT_STOP_FLAG');
        if ~isempty(flag) && islogical(flag) && flag
            stop = true;
            meta.stopped = true;
        end
    end
end
