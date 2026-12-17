function res = kt_run_quarter(config_file, do_plots)
%KT_RUN_QUARTER Negyedautó (bal kerék) kinematika futtatása egy konfigurációs Excelből.
%   res = kt_run_quarter('DAA_Front.xlsx')        % számolás + dashboard
%   res = kt_run_quarter('DAA_Front.xlsx', false) % csak számolás

    if nargin < 2 || isempty(do_plots), do_plots = true; end
    cfg = kt_load_config(config_file, 'Quarter');
    switch cfg.type
        case 'DAA',       res = kt_daa_quarter(cfg);
        case 'MULTILINK', res = kt_ml_quarter(cfg);
    end
    kt_print_corner_tables(res);
    p = kt_paths();
    kt_export_3x3(res, fullfile(p.output, sprintf('%s_Quarter_3x3.xlsx', res.name)));
    kt_save_results(res);
    if do_plots
        kt_quarter_dashboard(res);
    end
end
