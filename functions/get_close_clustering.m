function idx = get_close_clustering(x, y, N_neighbors)
  [~, sorted_id] = sort(x + y);
  D = pdist([x, y]);
  D_mat = squareform(D);
  N = size(D_mat, 1);
  idx = nan(N, 1);
  id_visited = [];
  count = 1;
  for ii = 1:N
    if ismember(sorted_id(ii), id_visited)
      continue
    end
    [~, id] = sort(D_mat(sorted_id(ii), :));
    %idの中でvisitedに含まれていないかつ、自分自身を除く
    id = setdiff(id, id_visited, 'stable');
    if length(id) > N_neighbors
      id = id(1:N_neighbors);
    end
    idx(id) = count;
    count = count + 1;
    id_visited = [id_visited, id];
  end