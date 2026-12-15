function kt_export_3x3(res, file)
%KT_EXPORT_3X3 3x3 eredménymátrix Excelbe (kormányzás x kerékút) a bal kerékre.
%   Sorblokkok: kormányzás (min, 0, max), oszlopok: compression / static / rebound.
%   Paraméterek: toe és camber a statikushoz képest, kpi, caster, scrub (kpi trail),
%   mechanical trail (caster trail) abszolút értékben.

    S  = res.L;
    zw = res.zero_wheel; zs = res.zero_steer; zr = res.zero_roll;
    nW = numel(res.wheel_travel_range); nS = numel(res.steering_range);

    steer_idx  = [1, zs, nS];
    travel_idx = [nW, zw, 1];
    steer_lbl  = kt_steer_labels(res);
    col_lbl    = {'compression', 'static', 'rebound'};
    par_lbl    = {'toe', 'camber', 'kpi', 'caster', 'kpi trail', 'caster trail'};
    par_unit   = {'°', '°', '°', '°', ' mm', ' mm'};
    sl = @(M) M(:, :, zr);
    par_data   = {sl(S.toe) - S.toe(zw, zs, zr), sl(S.camber) - S.camber(zw, zs, zr), ...
                  sl(S.kpi), sl(S.caster), sl(S.scrub_radius), sl(S.mechanical_trail)};

    out = cell(21, 12);
    for k = 1:3
        out{1, 2 + k} = col_lbl{k};
        out{1, 9 + k} = col_lbl{k};
    end
    for b = 1:3
        r0 = 2 + (b - 1) * 7;
        out{r0, 1} = steer_lbl{b};
        out{r0, 8} = steer_lbl{b};
        for p = 1:6
            row = r0 + p - 1;
            out{row, 2} = par_lbl{p};
            out{row, 9} = par_lbl{p};
            for c = 1:3
                v = round(par_data{p}(travel_idx(c), steer_idx(b)) * 1000) / 1000;
                if v == 0
                    out{row, 2 + c} = ['0', par_unit{p}];
                else
                    out{row, 2 + c} = sprintf('%.3f%s', v, par_unit{p});
                end
            end
        end
    end

    try
        writecell(out, file, 'Sheet', 'Munka1', 'Range', 'A1');
        disp(['3x3 eredmény mátrix exportálva: ', file]);
    catch err
        warning('kt:export', 'Az Excel export nem sikerült: %s (ha a fájl meg van nyitva Excelben, zárd be, és futtasd újra)', err.message);
    end
end
