function rep = kt_arb_report(arb, tw_heave, tw_roll, roll_range)
%KT_ARB_REPORT Stabilizator csavarodas ellenorzese tiszta heave-ben es roll-ban (csendes).

    rep = struct('has', arb.has, 'summary', 'ARB kikapcsolva.', 'warning', '', ...
        'max_heave_twist', NaN, 'max_roll_twist', NaN, 'deg_per_deg_roll', NaN);
    if ~arb.has, return; end
    mh = max(abs(tw_heave(:)));
    mr = max(abs(tw_roll(:)));
    if numel(roll_range) > 1
        pf = polyfit(roll_range(:), tw_roll(:), 1); k = pf(1);
    else
        k = NaN;
    end
    rep.max_heave_twist  = mh;
    rep.max_roll_twist   = mr;
    rep.deg_per_deg_roll = k;
    rep.summary = sprintf('ARB (%s-bar): max |twist| tiszta heave-ben = %.3f°, tiszta roll-ban = %.3f° (%.3f °twist / °roll)', ...
        arb.type, mh, mr, k);
    if mr > 1e-6 && mh > 0.25 * mr
        rep.warning = sprintf(['A stabilizátor heave-ben is jelentősen csavarodik (%.3f° vs %.3f° roll-ban) – ' ...
            'ellenőrizd a blade-ek irányát / a torziós rúd helyzetét (U vs Z)!'], mh, mr);
    end
end
