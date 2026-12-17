function [m, p] = kt_neighbor_steps(k, n)
%KT_NEIGHBOR_STEPS Szomszédos indexek a központi differenciához
%   (a tartomány szélein egyoldali differencia).

    if k == 1
        m = 1; p = 2;
    elseif k == n
        m = n - 1; p = n;
    else
        m = k - 1; p = k + 1;
    end
end
