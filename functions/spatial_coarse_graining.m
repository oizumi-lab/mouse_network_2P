function [resMat, x_new, y_new] = spatial_coarse_graining(denoiseMat, x, y, Ci)
%Ci:cluster indices (Nx1 vector)
  cluster_id = unique(Ci);
  N = length(cluster_id);
  if isempty(denoiseMat)
    denoiseMat = zeros(length(x), 1);
  end
  for i = 1:N
    ind         = find(Ci == cluster_id(i));
    x_new(i,1)  = mean(x(ind));
    y_new(i,1)  = mean(y(ind));
    resMat(i,:) = mean(denoiseMat(ind, :), 1);
  end
