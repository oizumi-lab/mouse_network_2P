% Plot Fig. 5d, e, f

param_i = 6; % parami = 6 corresonds to 0.05 for calc_all_density = 1
addpath(genpath('../'));
maxQ_str = '_maxQ';
weighted = 0;
each_nTrials = 200;
calc_all_density = 1;
roi_ac_option = 'default';
kernel_size_str = num2str(15);
apply_subsample = 0;
apply_coarse_graining = 0;

[roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, []);
[param_vec, param_str] = get_param_str(calc_all_density, apply_coarse_graining, param_i);

loaded_file_path = '../mouse_data/results/';
loaded_file_name_post = [kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, maxQ_str, param_str];

sleep_or_ane = 'sleep';
sleep_corr   = load([loaded_file_path, 'module_corr_with_partial_', sleep_or_ane, loaded_file_name_post, '.mat']);

sleep_or_ane = 'ane';
ane_corr     = load([loaded_file_path, 'module_corr_with_partial_', sleep_or_ane, loaded_file_name_post, '.mat']);

mod_cos_all{1} = [sleep_corr.mod_cos_all{1} ane_corr.mod_cos_all{1}];
mod_cos_all{2} = sleep_corr.mod_cos_all{2};
mod_cos_all{3} = ane_corr.mod_cos_all{2};
c_map = [0 0 1; 1 0 0; 0.7 0.7 0];
title_list = {'Awake', 'NREM', 'Anesthesia'};

for s_i = 1:length(mod_cos_all)
  myHistPlot(mod_cos_all{s_i}, c_map(s_i,:));
  %xlim([0 1.1])
  title(title_list{s_i});
end

function myHistPlot(data, c_map2)
  %figure('Position', [100 100 150 200]); %weighted
  %figure('Position', [100 100 150 240]); %consensus partitions
  %figure('Position', [100 100 200 200]); %maxQ other densities
  figure('Position', [100 100 160 160]);  %main figure
  %f = histogram(data, 'FaceColor', c_map2, 'binWidth', 0.05);
  f = histogram(data, 'FaceColor', c_map2);
  mean_value = mean(data);
  hold on;
  plot([mean_value mean_value], [0 max(get(gca,'ylim'))], 'k--', 'LineWidth', 2);
  hold off;
  xlabel('Cosine similarity');
  ylabel('# of pairs');
  box off;
  set(gca, 'FontSize', 12);
  num2str(mean_value, '%.2f');
  ylim([0 max(get(gca,'ylim'))*1.1])
  text(mean_value, max(get(gca,'ylim')), ['Mean=', num2str(mean_value, '%.2f')], 'HorizontalAlignment', 'center', 'VerticalAlignment', 'top', 'FontSize', 10);
end