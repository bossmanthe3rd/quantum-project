function varargout = encryption(varargin)
% ENCRYPTION  Encrypt screen of the application.
%      ENCRYPTION, by itself, opens the encrypt screen or brings the
%      existing one to the front.
%
%      H = ENCRYPTION returns the handle of the window.
%
% Type a Key value and a Si value, press Upload and pick an image. The
% image is encrypted, shown, sent with uploadToDropbox and its name, Si and
% Key are added to my.csv (the list the decrypt screen checks).
%
% The window is built in code (see app_window.m). The layout numbers are
% the ones stored in encryption.fig, the original GUIDE layout, which is no
% longer loaded. Works in both MATLAB and GNU Octave.

W = 240.571;  H = 57.635;                 % size of the layout in character units
[fig, isNew, s] = app_window('encryption_figure','encryption',W,H);

if isNew
    panelColor = [0.847 0.914 0.941];
    barColor   = [0.686 0.863 0.929];

    PW = 177.286;  PH = 32.412;
    pnl = uipanel('Parent',fig,'Units','normalized','Tag','uipanel1', ...
        'Position',[30.286 8.118 PW PH]./[W H W H],'BackgroundColor',panelColor);

    handles.axes2 = axes('Parent',pnl,'Units','normalized','Tag','axes2', ...
        'Position',[103.857 11.059 51.429 15.412]./[PW PH PW PH], ...
        'XTick',[],'YTick',[],'Box','on');

    uicontrol('Parent',pnl,'Style','text','Tag','k1','Units','normalized', ...
        'Position',[24.571 20 20.143 2.882]./[PW PH PW PH],'String','Key value', ...
        'BackgroundColor',panelColor,'ForegroundColor',[0 0 0],'FontSize',max(8,round(10*s)));
    uicontrol('Parent',pnl,'Style','text','Tag','si','Units','normalized', ...
        'Position',[25.286 13.529 19.857 2.588]./[PW PH PW PH],'String','Si value', ...
        'BackgroundColor',panelColor,'FontSize',max(8,round(10*s)));
    handles.in1 = uicontrol('Parent',pnl,'Style','edit','Tag','in1','Units','normalized', ...
        'Position',[55.857 20.176 28.714 3.118]./[PW PH PW PH],'String','', ...
        'BackgroundColor',[1 1 1],'FontSize',max(8,round(10*s)));
    handles.in2 = uicontrol('Parent',pnl,'Style','edit','Tag','in2','Units','normalized', ...
        'Position',[55.857 13.529 28.714 3.118]./[PW PH PW PH],'String','', ...
        'BackgroundColor',[1 1 1],'FontSize',max(8,round(10*s)));
    handles.pushbutton2 = uicontrol('Parent',pnl,'Style','pushbutton','Tag','pushbutton2','Units','normalized', ...
        'Position',[63.143 4.706 20.143 3.176]./[PW PH PW PH],'String','Upload', ...
        'BackgroundColor',[0.8 0.8 0.8],'ForegroundColor',[0.149 0.149 0.149], ...
        'FontSize',max(8,round(12*s)),'FontName','Times New Roman','FontWeight','bold', ...
        'Callback',@pushbutton2_Callback);
    uicontrol('Parent',pnl,'Style','text','Tag','text7','Units','normalized', ...
        'Position',[88.143 4.824 19.857 1.412]./[PW PH PW PH],'String','Image Name', ...
        'BackgroundColor',panelColor,'FontSize',max(8,round(10*s)));
    handles.edit5 = uicontrol('Parent',pnl,'Style','edit','Tag','edit5','Units','normalized', ...
        'Position',[108 4.647 44.714 2.706]./[PW PH PW PH],'String','', ...
        'BackgroundColor',[1 1 1],'FontSize',max(8,round(10*s)));

    uicontrol('Parent',fig,'Style','text','Tag','text9','Units','normalized', ...
        'Position',[30.143 43.588 176.857 9.588]./[W H W H], ...
        'String',{'Medical Image','Secure Encryption'}, ...
        'BackgroundColor',barColor,'ForegroundColor',[1 1 1], ...
        'FontSize',max(8,round(35*s)),'FontName','Times New Roman','FontWeight','bold');
    uicontrol('Parent',fig,'Style','pushbutton','Tag','pushbutton3','Units','normalized', ...
        'Position',[30.429 40.412 22.857 3.176]./[W H W H],'String','Back', ...
        'BackgroundColor',barColor,'ForegroundColor',[1 1 1], ...
        'FontSize',max(8,round(15*s)),'FontName','Times New Roman','FontWeight','bold', ...
        'Callback',@pushbutton3_Callback);
    uicontrol('Parent',fig,'Style','pushbutton','Tag','pushbutton4','Units','normalized', ...
        'Position',[187.286 40.412 19.857 3.176]./[W H W H],'String','Close', ...
        'BackgroundColor',barColor,'ForegroundColor',[1 1 1], ...
        'FontSize',max(8,round(15*s)),'FontName','Times New Roman','FontWeight','bold', ...
        'Callback',@pushbutton4_Callback);
    handles.text12 = uicontrol('Parent',fig,'Style','text','Tag','text12','Units','normalized', ...
        'Position',[30.571 5.176 176.571 3.118]./[W H W H], ...
        'String','Please select a Key value between zero and one. And a Si value between one and 4. ', ...
        'BackgroundColor',[0.988 0.851 0.851], ...
        'FontSize',max(8,round(12*s)),'FontName','Times New Roman','FontAngle','italic');

    handles.figure1 = fig;
    handles.output = fig;
    guidata(fig,handles);
end

if nargout
    varargout{1} = fig;
end
end


% --- Executes on button press in pushbutton2 (Upload).
function pushbutton2_Callback(hObject, eventdata)
handles = guidata(hObject);
k = str2double(get(handles.in1,'string'));
si = str2double(get(handles.in2,'string'));
if isnan(k) || isnan(si)
    errordlg('Please type a number for the Key value and for the Si value.','Missing key');
    return
end
[fname,path]=uigetfile('choose encryption image');
if isequal(fname,0)
    return                               % the file dialog was cancelled
end

% Encrypting takes a while: show that the window is busy
hint = get(handles.text12,'String');
set(handles.pushbutton2,'Enable','off');
set(handles.text12,'String','Encrypting the image, please wait. This can take a few minutes ...');
set(handles.figure1,'Pointer','watch');
drawnow;

try
    [encryption, filename] = encrypt_and_send(handles, [path,fname], k, si);
    set(handles.edit5,'String',filename)
catch err
    set(handles.pushbutton2,'Enable','on');
    set(handles.text12,'String',hint);
    set(handles.figure1,'Pointer','arrow');
    errordlg(err.message,'Encryption failed');
    return
end

set(handles.pushbutton2,'Enable','on');
set(handles.text12,'String',hint);
set(handles.figure1,'Pointer','arrow');
handles.encrypted = encryption;
guidata(hObject,handles);
end


function [encryption, filename] = encrypt_and_send(handles, imageFile, k, si)
% The encryption itself. This is the code of the original Upload button.
I=imread(imageFile);
r=256;
c=256;
if size(I, 3) > 1
  output = rgb2gray(I);
  else
    output = I;

end
%I=rgb2gray(I);
I=imresize(output,[r,c]);
%figure
%imshow(I)
key=zeros(1,r*c);
key(1)=k;
NEQR=zeros(r,c);
mm=1;
nn=1;
for i=1:2:r
    for j=1:2:c
      imgg=I(i:i+1,j:j+1);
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
        NEQR(i:i+1,j:j+1)=N;

    end
end

%figure,imshow(uint8(NEQR))
%title('NEQR Representation')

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

%figure,imshow(uint8(NEQR1))
%title('NEQR Representation of key')

for i=1:r
    for j=1:c
      keyy=NEQR1(i,j);
      bin_key=de2bi(keyy,8,'left-msb');
      aa=NEQR(i,j);
      a=de2bi(aa,8,'left-msb');
       b(1)=xor(a(1),a(5));
        b(2)=xor(a(2),a(6)) ;
        b(3)=xor(a(3),a(7));
        b(4)=xor(a(4),a(8));
        b(5)=xor(a(5),b(4));
        b(6)=xor(a(6),b(3));
        b(7)=xor(a(7),b(2));
        b(8)=xor(a(8),b(1));
        a1=bin_key;
        b1(1)=xor(b(1),a1(1));
        b1(2)=xor(b(2),a1(2));
        b1(3)=xor(b(3),a1(3));
        b1(4)=xor(b(4),a1(4));
        b1(5)=xor(b(5),a1(5));
        b1(6)=xor(b(6),a1(6));
        b1(7)=xor(b(7),a1(7));
        b1(8)=xor(b(8),a1(8));
        encryption(i,j)=(b1(1)*2^7)+(b1(2)*2^6)+(b1(3)*2^5)+(b1(4)*2^4)+(b1(5)*2^3)+(b1(6)*2^2)+(b1(7)*2^1)+(b1(8)*2^0);
        b1=[];



    end
end

 %figure
 %imshow(uint8(encryption))
 %title('encrypted')
 axes(handles.axes2)
 imshow(uint8(encryption));title('Encrypted');

 hhh=randi([1,100]);
 %hhhh=randi([1,1000000])
 filename = strcat(num2str(hhh),'.png');
%filename='siji.png'
 imwrite(uint8(encryption),filename)

 dropbox_accesskey = '';


 status = uploadToDropbox(dropbox_accesskey,filename);
 delete(filename)
 disp(filename)

 % Add "filename,si,key" as a new line of my.csv, the list the decrypt
 % screen checks. (The original kept this list in DB.mat as a MATLAB
 % "string" array and rewrote my.csv from it; Octave has no string type,
 % so the line is appended to my.csv directly.)
 csvFile = fullfile(fileparts(mfilename('fullpath')),'my.csv');
 needNewline = false;
 if exist(csvFile,'file')
     old = fileread(csvFile);
     needNewline = ~isempty(old) && old(end) ~= char(10);
 end
 fid = fopen(csvFile,'a');
 if needNewline
     fprintf(fid,'\r\n');
 end
 fprintf(fid,'%s,%s,%s\r\n',filename,sprintf('%.15g',si),sprintf('%.15g',k));
 fclose(fid);
end


% --- Executes on button press in pushbutton3 (Back).
function pushbutton3_Callback(hObject, eventdata)
ui
end

% --- Executes on button press in pushbutton4 (Close).
% Closes this screen. (This button used to be "Logout" and led back to the
% login screen; the application no longer has a login.)
function pushbutton4_Callback(hObject, eventdata)
delete(findall(0,'Type','figure','Tag','encryption_figure'));
end
