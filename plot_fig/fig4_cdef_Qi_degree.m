% Plot Fig. 4c, d, e, f
% Please set sleep_or_ane to 'sleep' or 'ane' before running this script.

sleep_or_ane = 'ane'; % 'sleep' or 'ane'

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
addpath(genpath('../'));
file_path_pre = '../mouse_data/results/';
load([file_path_pre, 'Q_percentile_sum_', sleep_or_ane, '.mat'], 'Q_sum', 'density_vec');

if strcmpi(sleep_or_ane, 'sleep')
  legend_list = {'Awake', 'NREM'};
  num_of_mice = 5;
else
  legend_list = {'Awake', 'Anesthesia'};
  num_of_mice = 4;
end

for density_i = 6 %if you want to plot the results for other connection density, change this value
  percentile_list = 2:2:100;
  for s_i = 1:2
    for mouse_num = 1:num_of_mice
      for list_i = 1:length(percentile_list)
        if strcmpi(sleep_or_ane, 'sleep') & mouse_num == 4
          Q_sum_mean{s_i}(mouse_num, list_i) = mean([Q_sum{list_i}{density_i}{s_i}{mouse_num}, Q_sum{list_i}{density_i}{s_i}{6}]);
        else
          Q_sum_mean{s_i}(mouse_num, list_i) = mean(Q_sum{list_i}{density_i}{s_i}{mouse_num});
        end
      end
    end
  end

  plot_network_result_mean(Q_sum_mean, percentile_list, sleep_or_ane, [100 100 200 200]);
  xticks(20:20:100);
  set(gca, 'fontsize', 10);
  set(findall(gcf, 'marker', 'x'), 'markersize', 3);
  set(findall(gcf, 'marker', 'o'), 'markersize', 2);
  xtickangle(0);
  xlabel('Degree percentile range');
  ylabel('Sum of Q_i in percentile range');
  title(['K = ', num2str(density_vec(density_i))]);

  [h,p,ci] = ttest(Q_sum_mean{1} - Q_sum_mean{2});
  figure('Position', [100 100 200 200])
  fill([percentile_list fliplr(percentile_list)], [ci(1,:) fliplr(ci(2,:))],[0.9 0.9 0.9], 'EdgeColor', 'none')
  hold on;
  plot(percentile_list, Q_sum_mean{1} - Q_sum_mean{2}, 'o', 'markeredgecolor', 'k', 'markersize', 3);
  plot(percentile_list, mean(Q_sum_mean{1} - Q_sum_mean{2}), 'k', 'linewidth', 2);
  plot([0 max(percentile_list)], [0 0], 'k');
  xlabel('Degree percentile range');
  ylabel(legend_list{1} + " - " + legend_list{2});
  xtickangle(0);
  box off;
  xticks([20:20:100]);
  set(gca, 'fontsize', 10)
  title(['K = ', num2str(density_vec(density_i))]);
end