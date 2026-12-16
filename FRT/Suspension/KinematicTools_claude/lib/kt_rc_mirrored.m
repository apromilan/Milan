function [RC, dg] = kt_rc_mirrored(cp_L, ia_pt_L, ia_dir_L)
%KT_RC_MIRRORED 3D roll center szimmetrikus tengelyre: a jobb oldal a bal
%   oldal Y-tükörképe (negyedautó és tiszta heave pivot).

    [RC, dg] = kt_rc_3d(cp_L, ia_pt_L, ia_dir_L, ...
        kt_mirror_y(cp_L(:)'), kt_mirror_y(ia_pt_L(:)'), kt_mirror_y(ia_dir_L(:)'));
end
