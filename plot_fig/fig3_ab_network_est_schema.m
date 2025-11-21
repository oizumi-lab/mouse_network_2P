% Plot Fig. 3a, b
% Please set sleep_or_ane to 'sleep' or 'ane' before running this script.

sleep_or_ane = 'sleep'; % 'sleep' or 'ane'

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
addpath(genpath('../'));

each_nTrials = 200;
kernel_size_str = num2str(15);
weighted = 0;
roi_ac_option = 'default';
calc_all_density = 1;
apply_subsample = 0;
apply_coarse_graining = 0;
nei_i = [];
maxQ_str = '_maxQ';

if strcmpi(sleep_or_ane, 'sleep')
  fr_i = 2;
  fr = 1500;
  tick_val = [2000 4000 6000];
  mouse_num = 5;
elseif strcmpi(sleep_or_ane, 'ane')
  fr_i = 1;
  fr = 2900;
  tick_val = [1000 2000 3000];
  mouse_num = 2;
end
[roi_ac_str, weighted_str] = get_file_name_str(roi_ac_option, weighted, apply_subsample, calc_all_density, apply_coarse_graining, nei_i);

loaded_file_path = '../mouse_data/results/';
loaded_file_name = [loaded_file_path, 'consensus_sp_res_', sleep_or_ane, kernel_size_str, weighted_str, '_', num2str(each_nTrials), roi_ac_str, maxQ_str, '.mat'];

if weighted == 0
  param_i = 6;
elseif weighted == 1
  param_i = 2;
end

load(loaded_file_name);
c_g = gray;
c_g = flipud(c_g);
load_sleep_or_ane_data;

%s_i = 1 -> Awake, s_i = 2 -> NREM or Anesthesia
for s_i = 1:2
  sleep_ind = frame.used_frame{s_i}(1+fr*(fr_i-1):fr*fr_i);
  corrMat = corrcoef(smoothed_spike(:, sleep_ind)');
  corrMat = corrMat - diag(diag(corrMat));
  corrMat(isnan(corrMat)) = 0;
  if weighted == 0
    binaryMat = densityBasedThresh(abs(corrMat), density_vec(param_i));
  elseif weighted == 1
    binaryMat = corrMat;
  end
  Ci_modified = get_Ci_sorted(Ci{s_i}{mouse_num}{param_i}(:,fr_i));
  [~, mod_ind] = sort(Ci_modified);

  m = max(abs(corrMat(:)));
  n = 256;
  blue = [linspace(0,1,n/2)', linspace(0,1,n/2)', ones(n/2,1)];
  red  = [ones(n/2,1), linspace(1,0,n/2)', linspace(1,0,n/2)'];
  divCmap = [blue; red];

  % Plot correlation matrix
  figure('Position', [200 100 600 600]); imagesc(corrMat); caxis([-0.3 0.3]); %colorbar;
  axis equal; axis tight; set(gca, 'fontsize', 7); colormap(divCmap);
  xlabel('ROI ID'); ylabel('ROI ID');
  xticks(tick_val); yticks(tick_val);

  % Plot binary adjacency matrix
  figure('Position', [200 100 600 600]); imagesc(binaryMat); axis equal; axis tight; set(gca, 'fontsize', 10); colormap(c_g);
  xlabel('ROI ID'); ylabel('ROI ID');
  xticks(tick_val); yticks(tick_val);

  % Plot binary adjacency matrix with sorted ROIs
  figure('Position', [200 100 600 600]); imagesc(binaryMat(mod_ind,mod_ind)); axis equal; axis tight; set(gca, 'fontsize', 10); colormap(c_g);
  xlabel('ROI ID (sorted)'); ylabel('ROI ID (sorted)');
  xticks(tick_val); yticks(tick_val);
end