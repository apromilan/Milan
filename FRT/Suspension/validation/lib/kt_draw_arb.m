function kt_draw_arb(ax, Parb)
%KT_DRAW_ARB Stabilizátor vonalas rajza. Parb: [6 3] (kt_arb_solve). ax: tengely vagy kt_scene.

    kt_gplot3(ax, Parb([1 2],1), Parb([1 2],2), Parb([1 2],3), 'c-', 'LineWidth', 2);
    kt_gplot3(ax, Parb([4 5],1), Parb([4 5],2), Parb([4 5],3), 'c-', 'LineWidth', 2);
    kt_gplot3(ax, Parb([2 3],1), Parb([2 3],2), Parb([2 3],3), 'b-', 'LineWidth', 3);
    kt_gplot3(ax, Parb([5 6],1), Parb([5 6],2), Parb([5 6],3), 'b-', 'LineWidth', 3);
    kt_gplot3(ax, Parb([3 6],1), Parb([3 6],2), Parb([3 6],3), '-', 'Color', [0.3 0.3 0.3], 'LineWidth', 4);
    kt_gscatter(ax, Parb(:,1), Parb(:,2), Parb(:,3), 20, [0 1 1]);
end
