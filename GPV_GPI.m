function [Iu] = GPV_GPI(Ii, order, Height, Width)

% 將輸入圖像轉換為 double 類型
Id = double(Ii);

% 初始化輸出的圖像大小為原來的兩倍
Iu = zeros(Height * 2, Width * 2, 3);

% 第一階段：將原始像素放置到倍增圖像的正確位置
for i = 1 : Height
    for j = 1 : Width
        for k = 1 : 3
            Iu(i*2-1, j*2-1, k) = Id(i, j, k);  % 將原始像素複製到新圖像中
        end
    end
end

Alpha = 0.5;
L_x  = (Width - 1) / (3 - 1);  % 計算水平插值區間
count = 2;

% 第二階段：水平方向的插值運算
for i = 1 : Height
    for p = 1 : 3
        for j = 1 : L_x
            % 水平插值
            x_head = GPI_GPM2_1(Id(i, (1 + (j - 1) * 2 : 3 + (j - 1) * 2), p), order, Alpha);
            for k = 1 : 2
                U = 2 * k;
                Iu(i * 2 - 1, count, p) = x_head(U);
                count = count + 2;
            end  
        end
        count = 2;  % 重置 count
    end    
end

% 垂直方向的插值運算
L_y  = (Height - 1) / (3 - 1);
for i = 1 : Width
    for p = 1 : 3
        for j = 1 : L_y
            % 垂直插值
            x_head = GPI_GPM2_1(Id((1 + (j - 1) * 2 : 3 + (j - 1) * 2), i, p), order, Alpha);
            for k = 1 : 2
                U = 2 * k;
                Iu(count, i * 2 - 1, p) = x_head(U);
                count = count + 2;
            end
        end
        count = 2;  % 重置 count
    end  
end

% 處理邊界條件
for i = 1 : Height * 2 - 1
    for j = 1 : 3
        Iu(i, Width * 2 + 1, j) = Iu(i, Width * 2 - 1, j);
    end
end

for i = 1 : Width * 2 - 1
    for j = 1 : 3
        Iu(Height * 2 + 1, i, j) = Iu(Height * 2 - 1, i, j);
    end
end

% 調整水平方向插值
for i = 1 : Height
    for p = 1 : 3
        for j = 1 : L_x
            Itemp = [Iu(i * 2, 1 + (j - 1) * 4, p), Iu(i * 2, 3 + (j - 1) * 4, p), Iu(i * 2, 5 + (j - 1) * 4, p)];
            x_head = GPI_GPM2_1(Itemp, order, Alpha);
            for k = 1 : 2
                U = 2 * k;
                Iu(i * 2, count, p) = x_head(U);
                count = count + 2;
            end
        end
        count = 2;
    end
end

% 最後移除第 513 行和列
Iu(:, 513, :) = [];
Iu(513, :, :) = [];

% 將結果轉換為 uint8 類型
Iu = uint8(Iu);

end

% function [Iu] = GPV_GPI(Ii,order,Height,Width)
% 
% Id = double(Ii);
% 
% for i = 1 : Height
%     for j = 1 : Width
%         for k = 1 : 3
%             Iu(i+i-1,j+j-1,k) = Id(i,j,k);
%         end
%     end
% end
% 
% Alpha = 0.5;
% L_x  = (Width - 1) / (3 - 1);
% %order = 2; 
% count = 2;
% for i = 1 :Height
%     for p =1 : 3
%         for j = 1 : L_x
%             [x_head] = GPI_GPM2_1(Id(i,(1 + (j - 1) * 2 : 3 + (j - 1) * 2),p),order,Alpha);
%             for k = 1 : 2
%                 U = 2 * k;
%                 Iu(i + i - 1,count,p)= x_head(U);
%                 count = count + 2;
%             end  
%         end
%         count = 2;
%     end    
% end
% %Iu = uint8(Iu);
% %imshow(Iu);
% 
% 
% L_y  = (Height - 1) / (3 - 1);
% for i = 1 :Width
%     for p = 1 : 3
%         for j = 1 : L_y
%             [x_head] = GPI_GPM2_1(Id((1 + (j - 1) * 2 : 3 + (j - 1) * 2),i,p),order,Alpha);
%             for k = 1 : 2
%                 U = 2 * k;
%                 Iu(count,i + i - 1,p)= x_head(U);
%                 count = count + 2;
%             end
%         end
%         count = 2;
%     end  
% end
% 
% for i = 1 : Height*2-1
%     for j = 1 : 3
%         Iu(i,Width*2+1,j) = Iu(i,Width*2-1,j);
%     end
% end
% 
% for i = 1 : Width*2-1
%     for j = 1 : 3
%         Iu(Height*2+1,i,j) = Iu(Height*2-1,i,j);
%     end
% end
% 
% 
% for i = 1 :Height
%     for p = 1 : 3
%         for j = 1 : L_x
%             Itemp = [Iu(i*2,1+(j-1)*4,p),Iu(i*2,3+(j-1)*4,p),Iu(i*2,5+(j-1)*4,p)];
%             [x_head] = GPI_GPM2_1(Itemp,order,Alpha);
%             for k = 1 : 2
%                 U = 2 * k;
%                 Iu(i*2,count,p)= x_head(U);
%                 count = count + 2;
%             end
%         end
%         count = 2;
%     end
% end
% 
% Iu(:,513,:)=[];
% Iu(513,:,:)=[];
% 
% Iu = uint8(Iu);
% end
% 
