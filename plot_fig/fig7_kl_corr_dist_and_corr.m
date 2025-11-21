%Fig. 7k, l

sleep_or_ane = 'sleep';
addpath(genpath('../'));
folder_pre = '../mouse_data/results/';
load([folder_pre, 'corr_and_dist_null_', sleep_or_ane, '.mat'], 'real_corr');
load([folder_pre, 'various_coarse_sp_res_', sleep_or_ane, '15.mat'], 'rho');

if strcmpi(sleep_or_ane, 'sleep')
  num_of_mice = 6;
elseif strcmpi(sleep_or_ane, 'ane')
  num_of_mice = 4;
end

for mouse_num = 1:num_of_mice
  for s_i = 1:2
    rho_trans{mouse_num}{s_i} = [real_corr{s_i}{mouse_num}', rho{s_i}{mouse_num}];
  end
end

rho_summary = get_prob_summary(rho_trans, sleep_or_ane);
nei_val = {'1', '2', '5', '10', '20', '40', '80', '160'};
plot_dist_and_module_pair(rho_summary, sleep_or_ane, nei_val);
ylim([-0.7 0.1])
set(gca, 'fontsize', 10);
set(gcf, 'Position', [100 100 170 250]);
xtickangle(0);
xlabel(''); ylabel('')