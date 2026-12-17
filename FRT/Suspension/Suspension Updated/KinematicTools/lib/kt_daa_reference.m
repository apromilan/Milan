function ref = kt_daa_reference(P_static, n0, wheel_radius)
%KT_DAA_REFERENCE Statikus referencia a double A-arm kerékállás-számításhoz.
%   P_static : [nPts 3] statikus pontok, n0: kerék kezdeti normálisa (3x1)

    A = [P_static(6, :); P_static(3, :); P_static(8, :)];
    ref.muA = mean(A);
    ref.A0  = A - ref.muA;
    ref.n0  = n0(:);
    c = P_static(15, :);
    ref.top    = c + [0 0  wheel_radius];
    ref.bottom = c + [0 0 -wheel_radius];
    ref.front  = c + [ wheel_radius 0 0];
    ref.rear   = c + [-wheel_radius 0 0];
end
