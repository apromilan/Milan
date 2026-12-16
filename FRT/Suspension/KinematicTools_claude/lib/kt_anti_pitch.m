function [anti_pct, phi_deg] = kt_anti_pitch(side_ic, cp, heave, st)
%KT_ANTI_PITCH Anti-dive (első) / anti-squat (hátsó) százalék és az
%   oldalnézeti lengőkar szöge (CP -> oldalnézeti IC).
%   st: kt_common_settings struktúra (wheelbase, cg_height, anti_mode, anti_percent)
%
%   dive : tan(Phi) = dz / (x_CP - x_IC)   (első tengely, fékezés)
%   squat: tan(Phi) = dz / (x_IC - x_CP)   (hátsó tengely, hajtás)
%   anti [%] = W * tan(Phi) * (pct/100) / h_CG * 100, ahol h_CG = h_CG,stat - heave

    dx = side_ic(1) - cp(1);
    dz = side_ic(3) - cp(3);
    if abs(dx) > 1.0 && norm(side_ic) < 1e5
        if strcmp(st.anti_mode, 'squat')
            tan_phi = dz / dx;
        else
            tan_phi = dz / (-dx);
        end
        phi_deg = rad2deg(atan(tan_phi));
    else
        tan_phi = 0;
        phi_deg = 0;
    end
    h_cg = st.cg_height - heave;
    if h_cg > 1.0
        anti_pct = (st.wheelbase * tan_phi * (st.anti_percent / 100) / h_cg) * 100;
    else
        anti_pct = 0;
    end
end
