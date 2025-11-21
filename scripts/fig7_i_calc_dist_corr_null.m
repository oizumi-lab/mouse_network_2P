% Compare correlation between activity correlation and cortical distance with that of null models

sleep_or_ane = 'ane';
% 'sleep' or 'ane'

% Set the parameter above

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if strcmpi(sleep_or_ane, 'sleep')
  fr = 1500;
  mouse_num = 5;
elseif strcmpi(sleep_or_ane, 'ane')
  fr = 2900;
  mouse_num = 2;
end

load_sleep_or_ane_data;
for s_i = 1:2
  sleep_frame = frame.used_frame{s_i};
  fr_size = floor(length(sleep_frame) / fr);
  for jj = 1:fr_size
    ind     = 1+fr*(jj-1) : fr*jj;
    dataMat = smoothed_spike(:, sleep_frame(ind));
    corrMat = corrcoef(dataMat');
    nan_i = ~isnan(diag(corrMat)); %get indices whose elements have valid correlation values
    corrVec = squareform(corrMat(nan_i, nan_i) - diag(diag(corrMat(nan_i, nan_i))));
    valued_x = ROIs.Centroid(nan_i, 1);
    valued_y = ROIs.Centroid(nan_i, 2);
    tic;
    null_corr = zeros(1, 1000);
    % Calculate correlation of null models
    parfor rand_i  = 1:1000
      perm_ind  = randperm(length(valued_x));
      D_null    = pdist([valued_x(perm_ind) valued_y(perm_ind)]);
      tmp_corr  = corrcoef(corrVec, D_null);
      null_corr(rand_i) = tmp_corr(1,2);
    end
    toc
    D_true  = pdist([valued_x valued_y]);
    tmp_corr = corrcoef(D_true, corrVec);
    real_corr{s_i}{mouse_num}(1,jj) = tmp_corr(1,2); % Get true correlation
    sorted_corr = sort(null_corr);
    null_corr_res{s_i}{mouse_num}(1,jj) = sorted_corr(25);  % Get 2.5 percentile correlation of the null model
    null_corr_res{s_i}{mouse_num}(2,jj) = sorted_corr(975); % Get 97.5 percentile correlation of the null model
  end
end
fprintf('%i\n', mouse_num)