function [h1, h2, h3, h4] = plot_network_result_mean(res_mean, density_vec, sleep_or_ane, fig_pos)
  if nargin < 4
    fig_pos = [100 100 350 300];
  end
  figure('Position', fig_pos);
  if strcmpi(sleep_or_ane, 'sleep')
    c_map2 = [1 0 0];
  elseif strcmpi(sleep_or_ane, 'ane')
    c_map2 = [0.7 0.7 0];
  end

  h1 = plot(density_vec, mean(res_mean{1}, 1), '-', 'color', 'b', 'linewidth', 2);
  hold on;
  h2 = plot(density_vec, mean(res_mean{2}, 1), '-', 'color', c_map2, 'linewidth', 2);
  h3 = plot(density_vec, res_mean{1}', 'markersize', 10, 'MarkerFaceColor', [0 0 1], 'MarkerEdgeColor', [0 0 1], 'Marker', "x", 'LineStyle',"none");
  h4 = plot(density_vec,res_mean{2}','markersize', 3, 'MarkerFaceColor', c_map2, 'MarkerEdgeColor', [0 0 0], 'Marker', "o", 'LineStyle',"none");
  set(gca, 'fontsize', 20)
  set(gca, 'Color', 'none')
  box off;
  %fig=gcf; fig.Color='none'; fig.InvertHardcopy = 'off';