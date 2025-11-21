% Get the degree percentile range for each mouse

sleep_or_ane = 'ane';
weighted = 0;
calc_all_density = 1;
maxQ_str = '_maxQ';
each_nTrials = 200;

% Set the parameters above

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
addpath(genpath('../'));
file_path = '../mouse_data/results/';
kernel_size_str = num2str(15);
roi_ac_option = 'default';
apply_subsample = 0;
apply_coarse_graining = 0;
nei_i = [];

[roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, nei_i);
loaded_file_name = ['../mouse_data/results/consensus_sp_res_', sleep_or_ane, kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, maxQ_str, '.mat'];
load(loaded_file_name, 'Q', 'Q_vec', 'deg', 'density_vec');

if strcmpi(sleep_or_ane, 'sleep')
  num_of_mice = 6;
elseif strcmpi(sleep_or_ane, 'ane')
  num_of_mice = 4;
end

percentile_list = 0.02:0.02:1.0;
percentile_title_list = get_percentile_title(percentile_list);

for density_i = 1:15
  x_a = [];
  x_n = [];
  for mouse_i = 1:num_of_mice
    for s_i = 1:2
      fr_size = size(Q_vec{s_i}{mouse_i}{density_i}, 2);
      if s_i == 1
        x_a = [x_a ones(1, fr_size) * mouse_i];
      else
        x_n = [x_n ones(1, fr_size) * mouse_i];
      end
      for fr_i = 1:fr_size
        deg_tmp = deg{s_i}{mouse_i}{density_i}(:, fr_i);
        Q_tmp   = Q_vec{s_i}{mouse_i}{density_i}(:, fr_i);
        for list_i = 1:length(percentile_list)
          [~, top_k_ind{s_i}{mouse_i}{density_i}{list_i}(:,fr_i)] = get_top_k_val(deg_tmp, percentile_list(list_i));
          if list_i == 1
            percentile_k_ind{s_i}{mouse_i}{density_i}{list_i}(:,fr_i) = top_k_ind{s_i}{mouse_i}{density_i}{list_i}(:,fr_i);
          else
            percentile_k_ind{s_i}{mouse_i}{density_i}{list_i}(:,fr_i) = (~top_k_ind{s_i}{mouse_i}{density_i}{list_i - 1}(:,fr_i)) & top_k_ind{s_i}{mouse_i}{density_i}{list_i}(:,fr_i);
          end
          Q_sum{list_i}{density_i}{s_i}{mouse_i}(fr_i) = sum(Q_tmp(percentile_k_ind{s_i}{mouse_i}{density_i}{list_i}(:,fr_i)));
        end
      end
    end
  end
end

%save([file_path, 'Q_percentile_sum_', sleep_or_ane, '.mat'], 'Q_sum', 'density_vec');