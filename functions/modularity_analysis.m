function [Q, moduSize, Ci] = modularity_analysis(corrMat, g, weighted)
  if nargin < 3
    weighted = 0;
  end
  N = length(corrMat);
  [bins, binsizes] = conncomp(graph(corrMat));
  if length(binsizes) > 1
    max_bin_ind = find(binsizes == max(binsizes));
    connected_ind = (bins == max_bin_ind(1));
    Ci_first = ones(1, N);
    conn_indices = find(connected_ind);
    Ci_first(conn_indices) = (2:numel(conn_indices)+1);
  else
    Ci_first = 1:N;
  end

  if weighted
    [Ci, Q] = community_louvain(corrMat, g, Ci_first, 'negative_asym');
  else
    [Ci, Q] = community_louvain(corrMat, g, Ci_first);
  end
  moduSize = length(unique(Ci));
