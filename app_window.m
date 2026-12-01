function [fig, isNew, s] = app_window(tag, name, wChars, hChars)
% APP_WINDOW  Create (or bring to the front) one window of the application.
%
%   [fig, isNew, s] = app_window(tag, name, wChars, hChars)
%
%   tag     unique label used to find the window again
%   name    text shown in the title bar
%   wChars  width  of the original GUIDE layout, in "character" units
%   hChars  height of the original GUIDE layout, in "character" units
%
%   fig     handle of the window
%   isNew   true if the window was just created (the caller must then add
%           its buttons), false if it already existed and was only raised
%   s       scale factor (1 or smaller) used to make the window fit the
%           screen; callers multiply their font sizes by it
%
% The window gets banner.jpg as a full-size background picture. The picture
% is drawn first, so every control added afterwards sits on top of it.
%
% Works in both MATLAB and GNU Octave.

% Octave keeps imresize/rgb2gray and de2bi in add-on packages that must be
% loaded once per session. MATLAB has no "pkg" command and skips this.
if exist('OCTAVE_VERSION','builtin')
    pkg load image
    pkg load communications
end

% Only one copy of each window: if it is already open, just show it
fig = findall(0,'Type','figure','Tag',tag);
if ~isempty(fig)
    fig = fig(1);
    isNew = false;
    s = getappdata(fig,'scale');
    figure(fig);
    return
end
isNew = true;

% The GUIDE layouts were sized in character units (about 5 x 13 pixels).
% Convert to pixels and shrink if the screen is too small.
scr = get(0,'ScreenSize');
wPx = wChars*5;
hPx = hChars*13;
s = min([1, 0.92*scr(3)/wPx, 0.82*scr(4)/hPx]);
wPx = round(wPx*s);
hPx = round(hPx*s);

fig = figure('Name',name,'NumberTitle','off','MenuBar','none','ToolBar','none', ...
    'Tag',tag,'Units','pixels','Color',[0.94 0.94 0.94], ...
    'Position',[round((scr(3)-wPx)/2) round((scr(4)-hPx)/2) wPx hPx]);
setappdata(fig,'scale',s);

% Background picture on an axes that fills the whole window
ah = axes('Parent',fig,'Units','normalized','Position',[0 0 1 1]);
bg = imread(fullfile(fileparts(mfilename('fullpath')),'banner.jpg'));
image(bg,'Parent',ah);
set(ah,'XLim',[0.5 size(bg,2)+0.5],'YLim',[0.5 size(bg,1)+0.5],'YDir','reverse', ...
    'Visible','off','HandleVisibility','off');
end
