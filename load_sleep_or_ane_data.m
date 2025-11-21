if ~exist('sleep_or_ane', 'var')
  sleep_or_ane = input('sleep or ane? -> ', 's');
end

[scriptDir, ~, ~] = fileparts(mfilename('fullpath'));
loaded_data_path_pre = [scriptDir, '/mouse_data/'];

load([loaded_data_path_pre, sleep_or_ane, '_data.mat'], 'smoothed_spike', 'ROIs', 'frame', 'state');