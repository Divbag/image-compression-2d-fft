
clear;
clc;

P = imread('mypicture.jpeg');      % Replace with your image

tol = 20;

[compressedP, compression_rate] = compress_image(P,tol);

figure

subplot(1,2,1)
imshow(P)
title('Original Image')

subplot(1,2,2)
imshow(compressedP)
title(['Compressed Image  Rate = ',num2str(compression_rate),'%'])

fprintf('Compression Rate = %.2f%%\n',compression_rate);

% ==========================================================
% compress_image
% ==========================================================

function [compressedP,compression_rate] = compress_image(P,tol)

% save original size of P

[rows,columns,colours] = size(P);

% Pad image

paddedP = pad15(P);

[padded_rows,padded_columns,~] = size(paddedP);

% initialize output

compressedP = zeros(size(paddedP),'uint8');

num_zeros = 0;

% process every colour

for colour = 1:3

    rows_of_15 = padded_rows/15;
    cols_of_15 = padded_columns/15;

    for r = 0:rows_of_15-1

        for c = 0:cols_of_15-1

            block = paddedP(15*r+1:15*r+15,...
                            15*c+1:15*c+15,...
                            colour);

            [modified,nz] = process_block(block,tol);

            num_zeros = num_zeros + nz;

            compressedP(15*r+1:15*r+15,...
                        15*c+1:15*c+15,...
                        colour) = modified;

        end

    end

end

% trim back to original image size

compressedP = compressedP(1:rows,1:columns,:);

% calculate compression rate

total_coefficients = padded_rows*padded_columns*3;

compression_rate = 100*num_zeros/total_coefficients;

end

% ==========================================================
% pad15
% ==========================================================

function P_padded = pad15(P)

[rows,columns,~] = size(P);

rm15 = mod(rows,15);
cm15 = mod(columns,15);

if rm15>0

    extraRows = 15-rm15;

    P_pad(:,:,1) = [P(:,:,1); zeros(extraRows,columns,'uint8')];
    P_pad(:,:,2) = [P(:,:,2); zeros(extraRows,columns,'uint8')];
    P_pad(:,:,3) = [P(:,:,3); zeros(extraRows,columns,'uint8')];

else

    P_pad = P;

end

[rows,columns,~] = size(P_pad);

if cm15>0

    extraCols = 15-cm15;

    P_padded(:,:,1) = [P_pad(:,:,1) zeros(rows,extraCols,'uint8')];
    P_padded(:,:,2) = [P_pad(:,:,2) zeros(rows,extraCols,'uint8')];
    P_padded(:,:,3) = [P_pad(:,:,3) zeros(rows,extraCols,'uint8')];

else

    P_padded = P_pad;

end

end

% ==========================================================
% process_block
% ==========================================================

function [newB,num_zeros] = process_block(B,tol)

F = fft2(double(B));

mask = abs(F) < tol;

newF = F;

newF(mask) = 0;

newB = ifft2(newF);

newB = real(newB);

newB(newB<0)=0;

newB(newB>255)=255;

newB = uint8(newB);

num_zeros = sum(mask(:));

end



P = imread('mypicture.jpeg');      % Replace with your image file

targetRates = [50 80 95];

images = cell(1,3);
rates = zeros(1,3);

for k = 1:3

    tol = 1;

    while true

        [img,rate] = compress_image(P,tol);

        if rate >= targetRates(k)

            images{k} = img;
            rates(k) = rate;

            fprintf('Target %.0f%% reached at tol = %d (%.2f%%)\n', ...
                    targetRates(k), tol, rate);

            break;

        end

        tol = tol + 1;

    end

end

figure

subplot(2,2,1)
imshow(P)
title('Original Image')

subplot(2,2,2)
imshow(images{1})
title(sprintf('Compression = %.2f%%',rates(1)))

subplot(2,2,3)
imshow(images{2})
title(sprintf('Compression = %.2f%%',rates(2)))

subplot(2,2,4)
imshow(images{3})
title(sprintf('Compression = %.2f%%',rates(3)))