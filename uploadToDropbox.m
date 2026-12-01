function output = uploadToDropbox(dropboxAccessToken,varargin)
% uploadToDropbox "sends" a file by copying it into the local folder
% shared_folder (created next to this file if it does not exist).
%
% The original version of this function uploaded the file to a Dropbox
% account using dropboxAccessToken. That account belongs to the original
% author of the project, so the transfer is done with a local folder
% instead. The first argument is kept so existing callers do not change;
% it is not used. A file with the same name in shared_folder is replaced.
%
% If a filename is given as the second argument that file is sent. If no
% filename is given, a dialog lets you pick the file.
%
% Works in both MATLAB and GNU Octave.

narginchk(1,2)

if isequal(nargin,1)
    [dataFileName, dataFilePath] = uigetfile('*.*','Select file to send');
    dataFile = fullfile(dataFilePath, dataFileName);
else
    dataFile = varargin{1};
end

if ~exist(dataFile,'file')
    error('uploadToDropbox:fileNotFound','Input file was not found.');
end

sharedFolder = fullfile(fileparts(mfilename('fullpath')),'shared_folder');
if ~exist(sharedFolder,'dir')
    mkdir(sharedFolder);
end

% Read the file as raw bytes and write the same bytes into shared_folder
[~,remoteFName,remoteExt] = fileparts(dataFile);
target = fullfile(sharedFolder,[remoteFName remoteExt]);

fid = fopen(dataFile,'r');
if fid < 0
    error('uploadToDropbox:unableToReadFile','Unable to read input file.');
end
data = fread(fid,Inf,'uint8=>uint8');
fclose(fid);

fid = fopen(target,'w');
if fid < 0
    error('uploadToDropbox:unableToUploadFile','Unable to write to shared_folder.');
end
fwrite(fid,data,'uint8');
fclose(fid);

if isequal(nargout,1)
    output = struct('name',[remoteFName remoteExt],'path',target,'size',numel(data));
end
