function [x_head] = GPI_GPM2_1(x_0,order,Alpha)
%[x_0] = audioread('f0101s.wav');
%x_0 = x_0';
%s = x_0;
x_0 = x_0 + 5;
%order = 2;
k = order + 1;
Nss = floor((length(x_0)-1)/(k-1));
count = 2;
    for i = 1 : Nss
        x_1 = cumsum(x_0(1 + (k-1)*(i-1) : k+(k-1)*(i-1)));
        for j = 1 : k
            X_1(j,1) = x_1(j);
        end
        for o = 1 : k  
            for j = 1 : k
                V(j,o) = j.^(o-1);  
            end
        end
        C = inv(V)*X_1;
        K = 1;
        for j = 1 : k + 2
            x_head_1(j) = 0;
                for c = 1 : length(C)
                    x_head_1(j) = x_head_1(j) + C(c,1)*K^(c-1);  
                end
            K = K + 0.5;    
        end
        
        for j = 2 : k + 2
            x_head_temp(j) = (x_head_1(j) - x_head_1(j-1))*2;
        end
        x_head_temp(1) = x_1(1);
        x_head_temp(2) = (Alpha*x_head_temp(1) + (1-Alpha)*x_head_temp(2));
        x_head_temp(4) = (Alpha*x_head_temp(3) + (1-Alpha)*x_head_temp(4));
        for j = 2 : k + 2
            x_head(count) = x_head_temp(j);
            count = count + 1;
        end
    end
    x_head(1) = x_0(1);
    x_head = x_head - 5;
    %Fitting_error = s(1:length(x_head)) - x_head;
    %subplot(2, 1, 1); plot(x_head); 
    %subplot(2, 1, 2); plot(Fitting_error); 

end
