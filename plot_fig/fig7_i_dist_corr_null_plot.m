% Plot Fig. 7i

sleep_or_ane = 'sleep';
[null_corr_ci_sleep, corr_val_sleep] = localGetSummary(sleep_or_ane);
sleep_or_ane = 'ane';
[null_corr_ci_ane, corr_val_ane] = localGetSummary(sleep_or_ane);

c_map2 = [0 0 1; 1 0 0; 0.7 0.7 0];
null_corr_ci_summary = [min(null_corr_ci_sleep(1,1), null_corr_ci_ane(1,1)); max(null_corr_ci_sleep(2,1), null_corr_ci_ane(2,1))];
null_corr_ci_summary = [null_corr_ci_summary null_corr_ci_sleep(:,2) null_corr_ci_ane(:,2)];
corr_val_summary{1} = [corr_val_sleep{1} corr_val_ane{1}];
corr_val_summary{2} = corr_val_sleep{2}; corr_val_summary{3} = corr_val_ane{2};

figure('Position', [100 100 120 250]);
x_val = [0.7 3.3];
y_val = [min(null_corr_ci_summary(1,:)) max(null_corr_ci_summary(2,:))];
fill([x_val fliplr(x_val)], [y_val(1) y_val(1) y_val(2) y_val(2)], [0.9 0.9 0.9], 'EdgeColor', 'none');
hold on;
for s_i = 1:3
  boxplot(corr_val_summary{s_i}, 'positions', s_i, 'colors', c_map2(s_i,:), 'Widths', 0.8, 'Symbol', '+', 'OutlierSize', 10);
end
xlim([0.5 3.5]);
ylim([-0.1 0.02])
xticks([1:3]); xticklabels({'Awake', 'NREM', 'Anesthesia'});
ylabel(['Correlation between', char(10), 'distance and correlation']);
xtickangle(90);
set(gca, 'fontsize', 10);
box off;

function [null_corr_ci, corr_val] = localGetSummary(sleep_or_ane)
  saved_file_path = ['../mouse_data/results/corr_and_dist_null_', sleep_or_ane, '.mat'];
  load(saved_file_path);
  for s_i = 1:2
    null_corr_ci_tmp = cell2mat(null_corr_res{s_i});
    null_corr_ci(1,s_i) = min(null_corr_ci_tmp(1,:));
    null_corr_ci(2,s_i) = max(null_corr_ci_tmp(2,:));
    corr_val{s_i} = cell2mat(real_corr{s_i});
  end
end