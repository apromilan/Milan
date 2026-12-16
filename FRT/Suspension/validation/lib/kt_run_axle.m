function res = kt_run_axle(config_file, do_plots)
%KT_RUN_AXLE Teljes tengely (bal + jobb) kinematika futtatása egy konfigurációs Excelből.
%   res = kt_run_axle('DAA_Front.xlsx')        % számolás + dashboard
%   res = kt_run_axle('DAA_Front.xlsx', false) % csak számolás (pl. a teljes autóhoz)

    if nargin < 2 || isempty(do_plots), do_plots = true; end
    cfg = kt_load_config(config_file, 'Axle');
    switch cfg.type
        case 'DAA',       res = kt_daa_axle(cfg);
        case 'MULTILINK', res = kt_ml_axle(cfg);
    end
    kt_save_results(res);
    if do_plots
        kt_axle_dashboard(res);
    end
end
