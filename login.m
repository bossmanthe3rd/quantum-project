function varargout = login(varargin)
% LOGIN  Starts the application by opening the menu screen.
%
% The application used to begin with a title page and a user ID / password
% window. That login step has been removed, so LOGIN now simply opens the
% menu (see ui.m). It is kept only so that the old start command still
% works; typing  ui  does the same thing.
%
%      H = LOGIN returns the handle of the menu window.

fig = ui;

if nargout
    varargout{1} = fig;
end
end
