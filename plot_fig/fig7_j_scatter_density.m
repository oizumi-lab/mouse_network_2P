% Plot Fig. 7j

sleep_or_ane = 'sleep';
addpath(genpath('../'));
N_neighbors_list = [2, 5, 10, 20, 40, 80, 160];
N_neighbors_list(1) = 1;
if strcmpi(sleep_or_ane, 'sleep')
  fr = 1500;
  mouse_num = 5;
  fr_i = 2;
elseif strcmpi(sleep_or_ane, 'ane')
  fr = 2900;
  mouse_num = 2;
  fr_i = 1;
end

load_sleep_or_ane_data;

% set params
clrmap_tmp = colorcet('L17'); % colormap

xEdges = 0:50:sqrt(2)*3000; % bin edges

for s_i = 1
  for nei_i = 1:length(N_neighbors_list)
    if nei_i > 1
      idx = get_close_clustering(x_coord, y_coord, N_neighbors_list(nei_i));
      [resMat, x_coarse, y_coarse] = spatial_coarse_graining(smoothMat, x_coord, y_coord, idx);
      if nei_i == 7
        yEdges = -0.5:0.05:1;
      else
        yEdges = -0.5:0.01:1; % bin edges
      end
    else
      resMat = smoothMat;
      x_coarse = x_coord;
      y_coarse = y_coord;
      yEdges = -0.5:0.01:1; % bin edges
    end
    sleep_frame = used_frame{s_i};
    ind = 1+fr*(fr_i-1) : fr*fr_i;
    corrMat = corrcoef(resMat(:, sleep_frame(ind))');
    corrMat(isnan(corrMat)) = 0;
    corrVec = squareform(corrMat - diag(diag(corrMat)));

    D_true  = pdist([x_coarse, y_coarse]);
    D_true  = D_true / 2048 * 3000;
    rho_tmp = corrcoef(D_true, corrVec);

    % count points in each bin
    counts = histcounts2(D_true, corrVec, xEdges, yEdges);

    % plot
    figure('Position', [850, 1300, 120, 100])
    imagesc(xEdges, yEdges, counts')
    axis xy
    %colorbar
    colormap(clrmap_tmp);
    xlabel([])
    ylabel([])
    xlim([0, 3500])
    ylim([-0.5, 1])
    xticks(0:1000:4000)
    xtickangle(0)
    box off;
    set(gca, 'FontName', 'Arial')
    set(gca, 'FontSize', 6)
  end
end
