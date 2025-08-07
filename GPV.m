clc;
clear;

%% 讀取影片
Vi = VideoReader('Tractor_8.mkv');
Width = Vi.Width;
Height = Vi.Height;
frame_d = Vi.NumFrames;  % 使用影片的實際帧數

Beta = 2;  % 放大倍率

% Debug: 打印帧數
disp(['影片總幀數: ', num2str(frame_d)]);

%% 處理每一帧
for i = 1:frame_d
    frame_temp = read(Vi, i);  % 讀取每一帧
    
    % 調用你的圖像處理函數
    [Iu] = GPV_GPI(frame_temp, 2, Height, Width);
    
    % 保存處理後的圖片
    imwrite(Iu, strcat(num2str(1 + (i - 1) * 2), '.bmp'), 'bmp');
end

%% 插入插值帧
order = 1;
Alpha = 0.1;
frame_L = frame_d - 1;  % 迴圈中的帧數

for l = 1:frame_L
    Ii1 = imread(strcat(num2str(1 + (l - 1) * 2), '.bmp'));
    Ii2 = imread(strcat(num2str(3 + (l - 1) * 2), '.bmp'));
    
    Ii1 = double(Ii1);
    Ii2 = double(Ii2);
    
    Iu = zeros(Height * Beta, Width * Beta, 3);  % 初始化輸出圖像
    
    for i = 1:Height * Beta
        for j = 1:Width * Beta
            for p = 1:3  % RGB通道
                x_0 = [Ii1(i, j, p), Ii2(i, j, p)];
                
                % 調用你的梯度預測模型函數
                [x_head] = GPV_GPM1_1(x_0, order);
                
                % 使用 Alpha 混合進行內插
                Iu(i, j, p) = Alpha * Ii1(i, j, p) + (1 - Alpha) * x_head;
            end
        end
    end
    
    Iu = uint8(Iu);  % 轉換為 8-bit 格式
    imwrite(Iu, strcat(num2str(2 + (l - 1) * 2), '.bmp'), 'bmp');
end
