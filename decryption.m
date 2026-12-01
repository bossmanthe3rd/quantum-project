function varargout = decryption(varargin)
% DECRYPTION  Decrypt screen of the application.
%      DECRYPTION, by itself, opens the decrypt screen or brings the
%      existing one to the front.
%
%      H = DECRYPTION returns the handle of the window.
%
% Type the image name, the Key and the Si that were used to encrypt it and
% press Download. If that exact combination is listed in my.csv the image
% is fetched with downloadFromDropbox, decrypted, shown and saved.
%
% The window is built in code (see app_window.m). The layout numbers are
% the ones stored in decryption.fig, the original GUIDE layout, which is no
% longer loaded. Works in both MATLAB and GNU Octave.

W = 240.571;  H = 58.25;                  % size of the layout in character units
[fig, isNew, s] = app_window('decryption_figure','decryption',W,H);

if isNew
    panelColor = [0.847 0.914 0.941];
    barColor   = [0.584 0.816 0.91];

    PW = 176.429;  PH = 33.353;
    pnl = uipanel('Parent',fig,'Units','normalized','Tag','uipanel1', ...
        'Position',[29.857 9.353 PW PH]./[W H W H],'BackgroundColor',panelColor);

    handles.axes2 = axes('Parent',pnl,'Units','normalized','Tag','axes2', ...
        'Position',[93.857 10.176 51.429 18.353]./[PW PH PW PH], ...
        'Color',[1 1 1],'XTick',[],'YTick',[],'Box','on');

    uicontrol('Parent',pnl,'Style','text','Tag','text11','Units','normalized', ...
        'Position',[20.857 25.294 21.429 1.588]./[PW PH PW PH],'String','Image name', ...
        'BackgroundColor',panelColor,'FontSize',max(8,round(10*s)));
    handles.edit4 = uicontrol('Parent',pnl,'Style','edit','Tag','edit4','Units','normalized', ...
        'Position',[51.714 24.882 28.571 3.118]./[PW PH PW PH],'String','', ...
        'BackgroundColor',[1 1 1],'FontSize',max(8,round(10*s)));
    uicontrol('Parent',pnl,'Style','text','Tag','text4','Units','normalized', ...
        'Position',[21 19.588 21.571 1.588]./[PW PH PW PH],'String','Key', ...
        'BackgroundColor',panelColor,'FontSize',max(8,round(10*s)));
    handles.e2 = uicontrol('Parent',pnl,'Style','edit','Tag','e2','Units','normalized', ...
        'Position',[51.429 18.882 28.714 3.118]./[PW PH PW PH],'String','', ...
        'BackgroundColor',[1 1 1],'FontSize',max(8,round(10*s)));
    uicontrol('Parent',pnl,'Style','text','Tag','text3','Units','normalized', ...
        'Position',[23 13.647 12.571 1.235]./[PW PH PW PH],'String','Si', ...
        'BackgroundColor',panelColor,'FontSize',max(8,round(10*s)));
    handles.e3 = uicontrol('Parent',pnl,'Style','edit','Tag','e3','Units','normalized', ...
        'Position',[51.286 12.824 28.714 3.118]./[PW PH PW PH],'String','', ...
        'BackgroundColor',[1 1 1],'FontSize',max(8,round(10*s)));
    handles.pushbutton1 = uicontrol('Parent',pnl,'Style','pushbutton','Tag','pushbutton1','Units','normalized', ...
        'Position',[51.857 7.059 28.714 3.176]./[PW PH PW PH],'String','Download', ...
        'BackgroundColor',[0.94 0.94 0.94], ...
        'FontSize',max(8,round(12*s)),'FontName','Times New Roman','FontWeight','bold', ...
        'Callback',@pushbutton1_Callback);

    uicontrol('Parent',fig,'Style','text','Tag','text6','Units','normalized', ...
        'Position',[30.143 45.471 175.571 8.412]./[W H W H], ...
        'String',{'MEDICAL IMAGE','SECURE ENCRYPTION'}, ...
        'BackgroundColor',barColor,'ForegroundColor',[1 1 1], ...
        'FontSize',max(8,round(30*s)),'FontName','Times New Roman','FontWeight','bold');
    uicontrol('Parent',fig,'Style','pushbutton','Tag','pushbutton3','Units','normalized', ...
        'Position',[30 42.824 16.571 2.882]./[W H W H],'String','Back', ...
        'BackgroundColor',barColor,'ForegroundColor',[1 1 1], ...
        'FontSize',max(8,round(15*s)),'FontName','Times New Roman','FontWeight','bold', ...
        'Callback',@pushbutton3_Callback);
    uicontrol('Parent',fig,'Style','pushbutton','Tag','pushbutton5','Units','normalized', ...
        'Position',[189.429 42.765 16.571 3.059]./[W H W H],'String','Close', ...
        'BackgroundColor',barColor,'ForegroundColor',[1 1 1], ...
        'FontSize',max(8,round(15*s)),'FontName','Times New Roman','FontWeight','bold', ...
        'Callback',@pushbutton5_Callback);
    handles.text8 = uicontrol('Parent',fig,'Style','text','Tag','text8','Units','normalized', ...
        'Position',[29.286 7.529 177.429 2.353]./[W H W H], ...
        'String','Request the sender for the decryption key and check the mails', ...
        'BackgroundColor',[0.988 0.851 0.851], ...
        'FontSize',max(8,round(10*s)),'FontName','Times New Roman','FontAngle','italic');

    handles.figure1 = fig;
    handles.output = fig;
    guidata(fig,handles);
end

if nargout
    varargout{1} = fig;
end
end


% --- Executes on button press in pushbutton1 (Download).
function pushbutton1_Callback(hObject, eventdata)
handles = guidata(hObject);
 filename = strtrim(get(handles.edit4,'string'));
 k = str2double(get(handles.e2,'string'));
 si = str2double(get(handles.e3,'string'));

% The image is decrypted only if this exact image name, Si and Key are
% listed in my.csv (one "filename,si,key" line per encrypted image).
% (The original read my.csv with importdata into a MATLAB "string" array;
% Octave has no string type, so the lines are compared directly.)
flag=0;
csvFile = fullfile(fileparts(mfilename('fullpath')),'my.csv');
if exist(csvFile,'file')
    lines = strsplit(fileread(csvFile),char(10));
    for i=1:numel(lines)
        parts = strsplit(strtrim(lines{i}),',');
        if numel(parts) >= 3 && strcmp(strtrim(parts{1}),filename) ...
                && str2double(parts{2}) == si && str2double(parts{3}) == k
            flag=1;
        end
    end
end

if flag==1
    % Decrypting takes a while: show that the window is busy
    hint = get(handles.text8,'String');
    set(handles.pushbutton1,'Enable','off');
    set(handles.text8,'String','Decrypting the image, please wait. This can take a few minutes ...');
    set(handles.figure1,'Pointer','watch');
    drawnow;

    try
        [decrypted, encrypted] = receive_and_decrypt(handles, filename, k, si);
    catch err
        set(handles.pushbutton1,'Enable','on');
        set(handles.text8,'String',hint);
        set(handles.figure1,'Pointer','arrow');
        errordlg(err.message,'Decryption failed');
        return
    end

    set(handles.pushbutton1,'Enable','on');
    set(handles.text8,'String',hint);
    set(handles.figure1,'Pointer','arrow');
    handles.encrypted = encrypted;
    handles.decrypted = decrypted;
    guidata(hObject,handles);
 else
    disp('wrong authentication')
    errordlg('Wrong authentication: this image name, Key and Si are not listed together.','Wrong authentication');
end
end


function [NEQR_retrieved, encryption] = receive_and_decrypt(handles, filename, k, si)
% The decryption itself. This is the code of the original Download button.
 dropbox_accesskey = '';
 downloadFromDropbox(dropbox_accesskey,{filename})

 %downloadFromDropbox(dropbox_accesskey,{filename})

 im = imread(filename);
% im=imread([pn,fn]);
[r,c,~] = size(im);
encryption=double(im);
decryption=zeros(r,c);
 b=[];
 b1=[];

key=zeros(1,r*c);
key(1)=k;

 for m=2:r*c
    key(m)=mod((si*(key(m-1)-(key(m-1)*key(m-1)))+(4-si)*((sin(pi*key(m-1)))/4)),1);
end
key1=zeros(1,r*c);
m=1;
for  i=2:r*c
    key1(m)=mod(abs(fix((key(m)-fix(key(m)))*10^8)),256);
    m=m+1;
end
%
% encryption=zeros(r,c);
key_enc=reshape(key1,[r,c]);



NEQR1=zeros(r,c);
mm=1;
nn=1;
ne=[];
for i=1:2:r
    for j=1:2:c
      imgg=key_enc(i:i+1,j:j+1);
        N = zeros(2);
      inc = 1;
      for kk=1:2
          for hh=1:2

              g=imgg(kk,hh);
              x=kk-1;
              y=hh-1;


              a=de2bi(g,8,'left-msb');
              ne(1)=taffoli(taffoli(double(a(1)),double(y),double(~x)),double(y),double(x));
             ne(2)=taffoli(taffoli(taffoli(double(a(2)),double(~y),double(x)),double(~x),double(y)),x,y);
             ne(3)=taffoli(taffoli(double(a(3)),double(x),double(~y)),double(x),double(y));
             ne(4)=taffoli(a(4),double(y),double(x));
             ne(5)=taffoli(taffoli(a(5),y,~x),double(y),double(x));
             ne(6)=taffoli(taffoli(a(6),double(x),double(~y)),double(x),double(y));
             ne(7)=taffoli(a(7),y,x);
             ne(8)=taffoli(a(8),y,x);
             neqr1=(ne(1)*2^7)+(ne(2)*2^6)+(ne(3)*2^5)+(ne(4)*2^4)+(ne(5)*2^3)+(ne(6)*2^2)+(ne(7)*2^1)+(ne(8)*2^0);
              nn=nn+1;
              N(inc) = neqr1;
              inc = inc+1;
          end
          mm=mm+1;
      end
        N = N';
        NEQR1(i:i+1,j:j+1)=N;

    end
end

% figure,imshow(uint8(NEQR1))
% title('NEQR Representation of key')


 for i=1:r
    for j=1:c
      keyy=NEQR1(i,j);
      a1=de2bi(keyy,8,'left-msb');
      aa=encryption(i,j);
      a=de2bi(aa,8,'left-msb');
%            a1=bin_key;
        b1(1)=xor(a(1),a1(1));
        b1(2)=xor(a(2),a1(2));
        b1(3)=xor(a(3),a1(3));
        b1(4)=xor(a(4),a1(4));
        b1(5)=xor(a(5),a1(5));
        b1(6)=xor(a(6),a1(6));
        b1(7)=xor(a(7),a1(7));
        b1(8)=xor(a(8),a1(8));





      b(8)=xor(b1(8),b1(1));
      b(7)=xor(b1(7),b1(2));
      b(6)=xor(b1(6),b1(3));
      b(5)=xor(b1(5),b1(4));
      b(4)=xor(b1(4),b(8));
      b(3)=xor(b1(3),b(7));
      b(2)=xor(b1(2),b(6)) ;
      b(1)=xor(b1(1),b(5));








        decryption(i,j)=(b(1)*2^7)+(b(2)*2^6)+(b(3)*2^5)+(b(4)*2^4)+(b(5)*2^3)+(b(6)*2^2)+(b(7)*2^1)+(b(8)*2^0);









    end
end
%   figure
%   imshow(uint8(decryption))
%  title('decrypted neqr image')
%

 NEQR_retrieved=zeros(r,c);
mm=1;
nn=1;
ne=[];
for i=1:2:r
    for j=1:2:c
      imgg=decryption(i:i+1,j:j+1);
        N = zeros(2);
      inc = 1;
      for kk=1:2
          for hh=1:2

              g=imgg(kk,hh);
              x=kk-1;
              y=hh-1;


              a=de2bi(g,8,'left-msb');
              ne(1)=taffoli(taffoli(double(a(1)),double(y),double(~x)),double(y),double(x));
             ne(2)=taffoli(taffoli(taffoli(double(a(2)),double(~y),double(x)),double(~x),double(y)),x,y);
             ne(3)=taffoli(taffoli(double(a(3)),double(x),double(~y)),double(x),double(y));
             ne(4)=taffoli(a(4),double(y),double(x));
             ne(5)=taffoli(taffoli(a(5),y,~x),double(y),double(x));
             ne(6)=taffoli(taffoli(a(6),double(x),double(~y)),double(x),double(y));
             ne(7)=taffoli(a(7),y,x);
             ne(8)=taffoli(a(8),y,x);
             neqr=(ne(1)*2^7)+(ne(2)*2^6)+(ne(3)*2^5)+(ne(4)*2^4)+(ne(5)*2^3)+(ne(6)*2^2)+(ne(7)*2^1)+(ne(8)*2^0);
              nn=nn+1;
              N(inc) = neqr;
              inc = inc+1;
          end
          mm=mm+1;
      end
        N = N';
        NEQR_retrieved(i:i+1,j:j+1)=N;

    end
end

% figure,imshow(uint8(NEQR_retrieved))
% title('NEQR retrived after decryption')
 axes(handles.axes2)
 imshow(uint8(NEQR_retrieved));title('Decrypted');
 imwrite(uint8(NEQR_retrieved),filename)
end


% --- Executes on button press in pushbutton3 (Back).
function pushbutton3_Callback(hObject, eventdata)
ui
end

% --- Executes on button press in pushbutton5 (Close).
% Closes this screen. (This button used to be "Logout" and led back to the
% login screen; the application no longer has a login.)
function pushbutton5_Callback(hObject, eventdata)
delete(findall(0,'Type','figure','Tag','decryption_figure'));
end
