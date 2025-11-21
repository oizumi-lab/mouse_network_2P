function color_map_ki = plot_Module_MAP(x, y, Ci, m_size, moduleClrCoding) %Ci: cluster indices(Nx1 vector)
  color_map_ki = [0.8 0.8 0.8;
  0.9290 0.6940 0.1250;
  0 0 1;
  0 1 1;
  1 0 1;
  0.4660 0.6740 0.1880;
  0 0.4470 0.7410;
  0.8500 0.3250 0.0980;
  0.4940 0.1840 0.5560;
  0.3010 0.7450 0.9330;
  0.6350 0.0780 0.1840;
  0 0 0];
  if nargin < 4
    m_size = 10;
  end
  %tmp_map = zeros(size(MAP));
  moduleID = unique(Ci);

  for i = 1:length(moduleID)
    ind = find(Ci == moduleID(i));

    if nargin < 5
      if mod(i, 12) == 0
        hold on;plot(x(ind),y(ind),'.', 'color', color_map_ki(end,:), 'markersize', m_size);
      else
        hold on;plot(x(ind),y(ind),'.', 'color', color_map_ki(mod(i, 12),:), 'markersize', m_size);
      end
    else
      hold on;plot(x(ind),y(ind),'.', 'color', moduleClrCoding(i,:), 'markersize', m_size);
    end
    axis equal
  end
