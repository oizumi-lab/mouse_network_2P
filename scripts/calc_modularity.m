% Calculate modularity

sleep_or_ane = 'ane';
% 'sleep' or 'ane'

weighted = 0;
% weighted = 0: binary networks
% weighted = 1: weighted networks

calc_all_density = 1;
% calc_all_density = 1: calculating modularity of binary networks at different connection densities
% calc_all_density = 0: calculating modularity of binary networks (K = 0.05) or weighted networks at different resolution parameters

apply_coarse_graining = 0;
% apply_coarse_graining = 0: modularity of single-cell resolution networks
% apply_coarse_graining = 1: modularity of coarse-grained networks

each_nTrials = 200;
% number of Louvain iterations

% Set the parameters above

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
addpath(genpath('../'));
apply_subsample = 0;
roi_ac_option = 'default';

% List of resolution parameter(s)
if weighted == 1 || calc_all_density == 0
  g_list = [0.5, 1.0, 1.5, 2.0];
elseif weighted == 0 && calc_all_density == 1
  g_list = 1.0;
end

% List of connection densities
if weighted == 0
  if apply_coarse_graining == 0
    density_vec = [0.008 0.01:0.01:0.1 0.15:0.05:0.3];
  elseif apply_coarse_graining == 1
    density_vec = 0.05:0.05:0.3;
  end
  density_num = length(density_vec);
end

if apply_coarse_graining == 0
  nei_loop_range = 1; % dummy loop
elseif apply_coarse_graining == 1
  nei_loop_range = 1:7;
end

kernel_size = 15; % kernel size for smoothing the deconvolved spike signals
if strcmpi(sleep_or_ane, 'sleep')
  fr = 1500;      % Window size of network analysis for wakefulness-sleep data
  mouse_num = 5;  % ID of mouse used for this analysis
elseif strcmpi(sleep_or_ane, 'ane')
  fr = 2900;      % Window size of network analysis for wakefulness-anesthesia data
  mouse_num = 2;  % ID of mouse used for this analysis
end

for nei_loop_i = nei_loop_range
  if apply_coarse_graining == 0
    nei_i = [];
  elseif apply_coarse_graining == 1
    nei_i = nei_loop_i;
  end
  total_time = 0;
  [roi_ac_str, weighted_str, N_neighbors_list, coarse_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, nei_i);

  load_sleep_or_ane_data;
  if apply_coarse_graining == 1
      x_coord = ROIs.Centroid(:, 1);
      y_coord = ROIs.Centroid(:, 2);
      idx = get_close_clustering(x_coord, y_coord, N_neighbors_list(nei_i));
      [resMat, x_coarse{mouse_num}, y_coarse{mouse_num}] = spatial_coarse_graining(smoothed_spike, x_coord, y_coord, idx);
  end

  % s_i = 1 -> Awake, s_i = 2 -> NREM or Anesthesia
  for s_i = 1:length(frame.used_frame)
    sleep_frame = frame.used_frame{s_i};
    if length(sleep_frame) >= fr
      fr_size = floor(length(sleep_frame) / fr);
      for j = 1:fr_size
        ind = 1+fr*(j-1) : fr*j;
        if apply_coarse_graining == 0
          dataMat = smoothed_spike(:, sleep_frame(ind));
        elseif apply_coarse_graining == 1
          dataMat = resMat(:, sleep_frame(ind)); % Coarse grained data
        end
        corrMat    = corrcoef(dataMat');
        corrMat(isnan(corrMat)) = 0;
        corrMat = corrMat - diag(diag(corrMat));
        N = size(corrMat, 1);
        if weighted == 0 && calc_all_density == 1 % Calculate modularity for binary networks at different connection densities
          Q_each        = nan(density_num*each_nTrials, 1);
          moduSize_each = nan(density_num*each_nTrials, 1);
          Ci_each       = nan(N, density_num*each_nTrials);
          saved_file_name = ['../mouse_data/modularity_res/', coarse_str, 'sp_res_', sleep_or_ane, '_density_all_', num2str(each_nTrials), roi_ac_str, '_', num2str(mouse_num), '_', num2str(s_i), '_', num2str(j), '.mat'];
          for density_i = 1:density_num
            tic;
            [binaryMat, ~] = densityBasedThresh(abs(corrMat), density_vec(density_i));
            tr_set = (density_i-1)*each_nTrials+1 : density_i*each_nTrials;
            [Q_each(tr_set,1), moduSize_each(tr_set,1), Ci_each(:,tr_set)] = repeat_modularity_analysis(binaryMat, g_list, weighted, each_nTrials); % Calculate modularity for each connection density
            fprintf('density_i: %d, mouse: %d, s_i: %d, j: %d\n', density_i, mouse_num, s_i, j);
            toc;
          end
          save(saved_file_name, 'Q_each', 'moduSize_each', 'Ci_each');
        elseif weighted == 1 % Calculate modularity for weighted networks at different resolution parameters
          tic;
          [Q_all{s_i}{mouse_num}(:,j), moduSize_all{s_i}{mouse_num}(:,j), Ci_all{s_i}{mouse_num}{j}] = repeat_modularity_analysis(corrMat, g_list, weighted, each_nTrials);
          fprintf('weighted, mouse: %d, s_i: %d, j: %d\n', mouse_num, s_i, j);
          toc;

        elseif weighted == 0 && calc_all_density == 0 % Calculate modularity for binary networks at different resolution parameters
          tic;
          density_i = 6; % Calculate modularity for binary networks with connection density K = 0.05 (density_i = 6)
          [binaryMat, thresh{s_i}{mouse_num}(j,1)] = densityBasedThresh(abs(corrMat), density_vec(density_i));
          [Q_all{s_i}{mouse_num}(:,j), moduSize_all{s_i}{mouse_num}(:,j), Ci_all{s_i}{mouse_num}{j}] = repeat_modularity_analysis(binaryMat, g_list, weighted, each_nTrials);
          fprintf('binary (K = 0.05, different γ), mouse: %d, s_i: %d, j: %d\n', mouse_num, s_i, j);
          toc;
        end
      end
    end
  end
  if ~(weighted == 0 && calc_all_density == 1)
    file_name = append('../mouse_data/modularity_res/', coarse_str, 'sp_res_', sleep_or_ane, num2str(kernel_size), weighted_str, '_', num2str(each_nTrials), roi_ac_str, '.mat');
    save(file_name, 'Q_all', 'moduSize_all', 'Ci_all', 'g_list', '-v7.3');
  end
end