sleep_or_ane = 'sleep';
%sleep_or_ane = 'sleep': load awake-sleep data
%sleep_or_ane = 'ane':   load awake-anesthesia data

[scriptDir, ~, ~] = fileparts(mfilename('fullpath'));
loaded_data_path_pre = [scriptDir, '/mouse_data/'];

load([loaded_data_path_pre, sleep_or_ane, '_data.mat']);


%%%%%%%%%%%% loaded variables %%%%%%%%%%%%
%dFF:            NxT dF/F matrix.
%spike:          NxT deconvolved spike matrix.
%smoothed_spike: NxT smoothed deconvolved spike matrix. This is used for correlation matrix calculation.

%used_frame:  Frames used for network analysis.
%             You can use used_frame{1} for awake, and used_frame{2} for NREM or Anesthesia.

%atlasID: Index of the atlas for each neuron, which corresponds to "index" row of the variable st.
%         For example, if atlasID(1) = 88, then, check st(88 + 1, :).
%         You can see that the first neuron belongs to Primary somatosensory area trunk layer 1.

%SleepState:  0: Awake, 0.5: Quiet wake, 1: NREM, 2: REM
%sleep_state: 0: Awake, 1: Anesthesia

%boundary_ind: Indices of the boundaries of the frames. For example, if boundary_ind(1) = 9500, then 9500 frame and 9501 frame are not recorded continuously.

%x_coord, y_coord: Coordinates of each neuron.