function [Q, Q_vec, within_corr, across_corr] = calc_modularity_weighted(corrMat, Ci, g)
  if nargin < 3
    g = 1;
  end
  N = size(corrMat, 1);
  corrMat = corrMat - diag(diag(corrMat));
  within_m_mat = (Ci == Ci');
  within_corr = mean(corrMat(within_m_mat & ~eye(N)));
  across_corr = mean(corrMat(~within_m_mat));
  corrMat_plus  = corrMat;
  corrMat_minus = corrMat;
  corrMat_plus(corrMat < 0)  = 0;
  corrMat_minus(corrMat > 0) = 0;
  corrMat_minus = corrMat_minus * (-1);
  v_plus       = sum(sum(corrMat_plus));
  v_minus      = sum(sum(corrMat_minus));
  e_plus       = (sum(corrMat_plus)'  * sum(corrMat_plus)  ./ v_plus) .* within_m_mat;
  e_minus      = sum(corrMat_minus)' * sum(corrMat_minus) ./ v_minus .* within_m_mat;
  w_plus = corrMat_plus .* within_m_mat;
  w_minus = corrMat_minus .* within_m_mat;
  Q_vec = sum(w_plus - g*e_plus, 2) ./ v_plus - sum(w_minus - g*e_minus, 2) ./ (v_plus + v_minus);
  Q = sum(Q_vec);
end
