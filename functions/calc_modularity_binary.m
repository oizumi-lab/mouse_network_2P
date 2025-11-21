function [Q, Q_vec, within_deg, across_deg] = calc_modularity_binary(adjMat, Ci, g) %Ci: N * 1 vector
  if nargin < 3
    g = 1;
  end
  deg = sum(adjMat, 2);  %degree
  m = sum(deg);          %number of edges (each undirected edge is counted twice)
  within_m_mat = (Ci == Ci');
  deg_mat = deg * deg';
  deg_mat(~within_m_mat) = 0;
  within_deg = sum(adjMat & within_m_mat, 2);
  across_deg = deg - within_deg;
  Q_vec = (within_deg - g * (sum(deg_mat, 2) / m)) / m;
  Q = sum(Q_vec);