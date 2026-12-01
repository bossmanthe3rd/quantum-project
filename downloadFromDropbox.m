function downloadFromDropbox(dropboxAccessToken,fileNames,varargin)
% downloadFromDropbox "receives" files by copying them out of the local
% folder shared_folder (next to this file), where uploadToDropbox put them.
%
% The original version of this function downloaded the files from a
% Dropbox account using dropboxAccessToken. That account belongs to the
% original author of the project, so the transfer is done with a local
% folder instead. The first argument is kept so existing callers do not
% change; it is not used.
%
% fileNames is a cell array of filenames to be received.
% Files are saved in the current folder by default; a different folder
% can be given as a third argument.
%
% Works in both MATLAB and GNU Octave.

narginchk(2,3);

if isequal(nargin,2)
    downloadPath = pwd;
else
    if ~exist(varargin{1},'dir')
        error('downloadFromDropbox:pathNotFound','Download path does not exist.');
    end
    downloadPath = varargin{1};
end

sharedFolder = fullfile(fileparts(mfilename('fullpath')),'shared_folder');

for i = 1:length(fileNames)

    source = fullfile(sharedFolder,fileNames{i});
    if ~exist(source,'file')
        error('downloadFromDropbox:unableToDownloadFile','Unable to download file: %s (not found in shared_folder)',fileNames{i});
    end

    % Read the file as raw bytes and write the same bytes into downloadPath
    fid = fopen(source,'r');
    rawData = fread(fid,Inf,'uint8=>uint8');
    fclose(fid);

    fullPath = fullfile(downloadPath,fileNames{i});
    fileID = fopen(fullPath,'w');
    if fileID < 0
        error('downloadFromDropbox:unableToSaveFile','Unable to save downloaded file %s in the downloadPath',fileNames{i});
    end
    fwrite(fileID,rawData,'uint8');
    fclose(fileID);

end
