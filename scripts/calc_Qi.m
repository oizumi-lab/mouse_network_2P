% Calculate each neuron's contribution to modularity
% Q_vec{s_i}{mouse_num}{param_i}(:,j) is the vector of contributions for each neuron
% - s_i: state index
%   - 1: Awake
%   - 2: NREM or Anesthesia
% - mouse_num: Mouse ID
%   - mouse_num = 5 is used for wakefulness-sleep data
%   - mouse_num = 2 is used for wakefulness-anesthesia data
% - param_i: Index for resolution parameter or connection density
%   - If calc_all_density = 0, this is the index for 'g_list'
%   - If calc_all_density = 1, this is the index for 'density_vec'
% - j: Window index

sleep_or_ane = 'ane';
weighted = 0;
calc_all_density = 1;
maxQ_str = '_maxQ';
each_nTrials = 200;

% Set the parameters above
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

addpath(genpath('../'));
g_list = [0.5, 1.0, 1.5, 2.0]; % list of resolution parameters
roi_ac_option = 'default';
kernel_size_str = num2str(15);
apply_subsample = 0;
nei_i = [];
apply_coarse_graining = 0;
if weighted == 0
  if apply_coarse_graining == 0
    density_vec = [0.008 0.01:0.01:0.1 0.15:0.05:0.3];
  elseif apply_coarse_graining == 1
    density_vec = 0.05:0.05:0.3;
  end
end

if strcmpi(sleep_or_ane, 'sleep')
  fr = 1500;
  mouse_num = 5;
elseif strcmpi(sleep_or_ane, 'ane')
  fr = 2900;
  mouse_num = 2;
end

[roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, nei_i);

loaded_file_name = ['../mouse_data/results/consensus_sp_res_', sleep_or_ane, kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, maxQ_str, '.mat'];
load(loaded_file_name, 'Ci');

load_sleep_or_ane_data;
for s_i = 1:length(frame.used_frame)
  sleep_frame = frame.used_frame{s_i};
  if length(sleep_frame) >= fr
    fr_size = floor(length(sleep_frame) / fr);
    for j = 1:fr_size
      ind = 1+fr*(j-1) : fr*j;
      dataMat = smoothed_spike(:, sleep_frame(ind));
      corrMat = corrcoef(dataMat');
      corrMat(isnan(corrMat)) = 0;
      tic;
      if weighted == 1
        for param_i = 1:length(g_list)
          [Q{s_i}{mouse_num}(j, param_i), Q_vec{s_i}{mouse_num}{param_i}(:,j), within_corr{s_i}{mouse_num}(j, param_i), across_corr{s_i}{mouse_num}(j, param_i)] = calc_modularity_weighted(corrMat, Ci{s_i}{mouse_num}{param_i}(:, j), g_list(param_i));
        end
      elseif weighted == 0 && calc_all_density == 1
        for density_i = 1:length(density_vec)
          [binaryMat, thresh{s_i}{mouse_num}(j, density_i)] = densityBasedThresh(abs(corrMat), density_vec(density_i));
          [Q{s_i}{mouse_num}(j, density_i), Q_vec{s_i}{mouse_num}{density_i}(:,j), within_deg{s_i}{mouse_num}{density_i}(:, j), across_deg{s_i}{mouse_num}{density_i}(:, j)] = calc_modularity_binary(binaryMat, Ci{s_i}{mouse_num}{density_i}(:, j));
        end
      elseif weighted == 0 && calc_all_density == 0
        density_i = 6;
        [binaryMat, thresh{s_i}{mouse_num}(j, 1)] = densityBasedThresh(abs(corrMat), density_vec(density_i));
        for param_i = 1:length(g_list)
          [Q{s_i}{mouse_num}(j, param_i), Q_vec{s_i}{mouse_num}{param_i}(:,j), within_deg{s_i}{mouse_num}{param_i}(:, j), across_deg{s_i}{mouse_num}{param_i}(:, j)] = calc_modularity_binary(binaryMat, Ci{s_i}{mouse_num}{param_i}(:, j), g_list(param_i));
        end
      end
      time = toc;
      fprintf('mouse: %d, s_i: %d, j: %d, time: %f\n', mouse_num, s_i, j, time);
    end
  end
end