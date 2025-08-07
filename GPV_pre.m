clc;
clear;
%%
Vi = VideoReader('Tears.mkv');
frame = Vi.Duration*Vi.FrameRate;
frame_d = fix(frame+0.5);
%frame_d = round((frame+0.5)/2);

%%
for i = 1:frame_d
    %frame_temp = read(Vi,1+2*(i-1));
    frame_temp = read(Vi,i);
    %imshow(frame);
    imwrite(frame_temp, strcat(num2str(i), '_h265.bmp'), 'bmp');
end

%%
% for i = 1 : frame_d 
%     imageName = strcat(num2str(i),'.bmp');
%     I = imread(imageName);
%     I_NNI = imresize(I, 0.5, 'nearest');
%     imwrite(I_NNI,strcat(num2str(i), '.bmp'), 'bmp');
% end
%% 修正的調整大小迴圈
for i = 1 : frame_d 
    imageName = strcat(num2str(i),'_h265.bmp');  % 使用正確的檔案名稱
    I = imread(imageName);  % 讀取圖像
    I_NNI = imresize(I, 0.5, 'nearest');  % 調整圖像大小
    imwrite(I_NNI, strcat(num2str(i), '_resized.bmp'), 'bmp');  % 以新名稱保存
end

%%
% workingDir='.\\';
% imageNames = dir(fullfile(workingDir, '*.bmp'));
% imageNames = {imageNames.name}';
% outputVideo = VideoWriter('Tears_2_T(α=0.3).avi');
% outputVideo.FrameRate = Vi.FrameRate;
% open(outputVideo)
% for ii = 1:length(imageNames)
%    str = char(strcat(workingDir, string(ii), ".bmp"));
%    f = im2frame(imread(str));
%    writeVideo(outputVideo,f);
% end
% close(outputVideo)
%% 修正的影片生成迴圈
workingDir = '.\\';  % 確保工作目錄設置正確
imageNames = dir(fullfile(workingDir, '*_h265.bmp'));  % 匹配含有 _h265.bmp 的檔案
imageNames = {imageNames.name}';
outputVideo = VideoWriter('Tears_2_T(α=0.3).avi');
outputVideo.FrameRate = Vi.FrameRate;
open(outputVideo)

for ii = 1:length(imageNames)
   imageName = fullfile(workingDir, imageNames{ii});  % 使用 imageNames 中的實際名稱
   f = im2frame(imread(imageName));  % 讀取並轉換為影格
   writeVideo(outputVideo, f);  % 寫入影片
end

close(outputVideo)





                        