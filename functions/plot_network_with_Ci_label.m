function moduleClrCoding = plot_network_with_Ci_label(denoiseMat, binaryMat, Ci, use_gray, moduleClrCoding)
  if nargin < 4
    use_gray = 1;
  end

  % module index
  nModule = length(unique(Ci));
  if nargin < 5
    if use_gray == 1
      moduleClrCoding(1,:) = [0.8 0.8 0.8];
      moduleClrCoding = [moduleClrCoding; hsv(nModule - 1)];
    else
      moduleClrCoding = hsv(nModule);
    end
  end
  nROI    = length(binaryMat);
  moduleClrs = zeros(nROI, 1, 3);
  for i = 1:nROI
      moduleClrs(i,1,:) = moduleClrCoding(Ci(i), :);
  end


  %% set figure size parameters
  % figure size
  figPosition = [50 50 500 500];


  corrMatWidth = 0.25;
  clrBarWidth = 0.02;
  timeCourseWidth = 0.5;
  figHeight = corrMatWidth;

  marginH = (1-corrMatWidth-2*clrBarWidth-timeCourseWidth)/3;
  marginV = (1-figHeight)/2;


  pos_clrBarL = [marginH, marginV, clrBarWidth, figHeight];
  pos_clrBarB = [marginH+clrBarWidth, marginV-clrBarWidth, figHeight, clrBarWidth];
  pos_corrMat = [marginH+clrBarWidth, marginV, figHeight, figHeight];

  pos_tc = [2*marginH+clrBarWidth+corrMatWidth, marginV, timeCourseWidth, figHeight];
  pos_clrBarR = [2*marginH+clrBarWidth+corrMatWidth+timeCourseWidth, marginV, clrBarWidth, figHeight];


  %% plot
  figure('Position', figPosition)

  %%%%%%%% corrMat %%%%%%%%
  % left colorbar
  ax_clrBarL = axes('Position', pos_clrBarL);
  image(ax_clrBarL, moduleClrs)
  ax_clrBarL.XTick = [];
  ax_clrBarL.YTick = [];

  % bottom colorbar
  ax_clrBarB = axes('Position', pos_clrBarB);
  image(ax_clrBarB, moduleClrs)
  ax_clrBarB.XTick = [];
  ax_clrBarB.YTick = [];
  camroll(90)

  % corrMat
  ax_corrMat = axes('Position', pos_corrMat);
  imagesc(ax_corrMat, binaryMat)
  ax_corrMat.XTick = [];
  ax_corrMat.YTick = [];

  %%%%%%%% time course %%%%%%%%
  % left colorbar
  ax_clrBarR = axes('Position', pos_clrBarR);
  image(ax_clrBarR, moduleClrs)
  ax_clrBarR.XTick = [];
  ax_clrBarR.YTick = [];

  % time course
  ax_corrMat = axes('Position', pos_tc);
  imagesc(ax_corrMat, denoiseMat)
  c_g = gray;
  c_g = flipud(c_g);
  colormap(c_g);

  caxis([0 0.01]);%%%
  xticks([0:375:1500]); xticklabels('')
  yticklabels('')
  xlabel('Time')
  ylabel('ROI ID')





