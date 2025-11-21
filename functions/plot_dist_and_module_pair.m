function f = plot_dist_and_module_pair(prob_summary_c, sleep_or_ane, dis_label)
  if strcmpi(sleep_or_ane, 'sleep')
    c_map2 = [1 0 0];
  elseif strcmpi(sleep_or_ane, 'ane')
    c_map2 = [0.7 0.7 0];
  end
  if nargin < 3
    dis_label = {'0-500', '500-1000', '1000-1500', '1500-2000', '2000-2500', '2500-'};
  end
  x_ind = [1:length(dis_label)];
  num_of_mice = size(prob_summary_c{1}, 1);
  figure('Position', [100 100 350 250]);
  rep_ind = repelem(x_ind, num_of_mice);
  hold on; plot(rep_ind-0.1, prob_summary_c{1}(:), 'markersize', 5, 'MarkerFaceColor', [0 0 1], 'MarkerEdgeColor', [0 0 0], 'Marker', "o", 'LineStyle',"none")
  plot(x_ind-0.1, prob_summary_c{1}','color', [0 0 1], 'LineWidth', 1)
  plot(rep_ind+0.1, prob_summary_c{2}(:),'markersize', 5, 'MarkerFaceColor', c_map2, 'MarkerEdgeColor', [0 0 0], 'Marker', "o", 'LineStyle',"none")
  plot(x_ind+0.1, prob_summary_c{2}','color', c_map2, 'LineWidth', 1)
  ylim([0 0.8])
  plot([rep_ind-0.1; rep_ind+0.1], [prob_summary_c{1}(:) prob_summary_c{2}(:)]', 'color', [0 0 0], 'linewidth',1);
  xlabel('Cortical distance (μm)')
  ylabel(['Proportion of neuron',  char(10), 'pairs belonging to', char(10), 'the same module']);
  xticks(x_ind);
  xticklabels(dis_label);
  xtickangle(90);
  set(gca, 'fontsize', 10);
  %set(gca, 'Color', 'none');
  %set(gcf, 'Color', 'none');
  %set(gcf, 'InvertHardcopy', 'off');
end