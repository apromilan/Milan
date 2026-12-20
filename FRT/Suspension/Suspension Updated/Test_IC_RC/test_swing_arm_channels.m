%% TEST_SWING_ARM_CHANNELS — Kiolvassuk az OptKin 8 Swing Arm csatornáját!
clear; clc;
opt_dir = 'C:\Users\Milán\Desktop\FRT\GitHub\Mechanical-codes\Optimum Kinematics\FRED-006\Validation_Motions';
X = readcell(fullfile(opt_dir, 'Bump_Roll0_Steer_Result.xlsx'), 'Sheet', 1);
hdrs = cell(1, size(X, 2));
for c = 1:size(X, 2), if ismissing(X{8,c}), hdrs{c}=''; else, hdrs{c}=char(string(X{8,c})); end, end

for s_i = 1:2
    if s_i==1, side='Front Left'; rows=[10 20 30]; else, side='Rear Left'; rows=20; end
    for r = rows
        get1 = @(nm) X{r, find(strcmp(hdrs, sprintf('%s [%s]', nm, side)),1)};
        get3 = @(nm) [X{r, find(strcmp(hdrs, sprintf('%s X [%s]', nm, side)),1)}, ...
                      X{r, find(strcmp(hdrs, sprintf('%s Y [%s]', nm, side)),1)}, ...
                      X{r, find(strcmp(hdrs, sprintf('%s Z [%s]', nm, side)),1)}];
        cp  = get3('Tire Contact Patch');
        wc  = get3('Wheel Center');
        fic = get3('Front View Instantaneous Center');
        sic = get3('Side View Instantaneous Center');
        fvsa_L = get1('Front View Swing Arm Length');
        fvsa_A = get1('Front View Swing Arm Angle');
        svsa_L = get1('Side View Swing Arm Length');
        svsa_A = get1('Side View Swing Arm Angle');
        tfvsa_L = get1('Tire Front View Swing Arm Length');
        tfvsa_A = get1('Tire Front View Swing Arm Angle');
        tsvsa_L = get1('Tire Side View Swing Arm Length');
        tsvsa_A = get1('Tire Side View Swing Arm Angle');

        fprintf('\n=== %s r=%d (toe=%.2f, cam=%.2f) ===\n', side, r, get1('Toe Angle'), get1('Camber Angle'));
        fprintf('  CP  = [%.3f, %.3f, %.3f] | WC = [%.3f, %.3f, %.3f]\n', cp, wc);
        fprintf('  FIC = [%.3f, %.3f, %.3f] | hypot_YZ(FIC-CP)=%.3f, atan2d=%.4f | hypot_YZ(FIC-WC)=%.3f, atan2d=%.4f\n', ...
            fic, hypot(fic(2)-cp(2), fic(3)-cp(3)), atan2d(fic(3)-cp(3), cp(2)-fic(2)), ...
            hypot(fic(2)-wc(2), fic(3)-wc(3)), atan2d(fic(3)-wc(3), wc(2)-fic(2)));
        fprintf('  FVSA : L=%.3f, A=%.4f | Tire FVSA: L=%.3f, A=%.4f\n', fvsa_L, fvsa_A, tfvsa_L, tfvsa_A);
        fprintf('  SIC = [%.3f, %.3f, %.3f] | hypot_XZ(SIC-CP)=%.3f, atan2d=%.4f | hypot_XZ(SIC-WC)=%.3f, atan2d=%.4f\n', ...
            sic, hypot(sic(1)-cp(1), sic(3)-cp(3)), atan2d(sic(3)-cp(3), cp(1)-sic(1)), ...
            hypot(sic(1)-wc(1), sic(3)-wc(3)), atan2d(sic(3)-wc(3), wc(1)-sic(1)));
        fprintf('  SVSA : L=%.3f, A=%.4f | Tire SVSA: L=%.3f, A=%.4f\n', svsa_L, svsa_A, tsvsa_L, tsvsa_A);
    end
end
