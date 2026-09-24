

clear;
clc;

% -------------------- TEST pad15 -------------------------

P = imread('mypicture.jpeg');      % Replace with your image

P_padded = pad15(P);

fprintf('Original Size : %d x %d x %d\n',size(P));
fprintf('Padded Size   : %d x %d x %d\n',size(P_padded));

% ---------------- TEST process_block ---------------------

B = P_padded(1:15,1:15,1);

tol = 20;

[newB,num_zeros] = process_block(B,tol);

fprintf('\n');
fprintf('Zeros after compression = %d\n',num_zeros);

figure
subplot(1,2,1)
imshow(uint8(B))
title('Original Block')

subplot(1,2,2)
imshow(newB)
title('Compressed Block')


function P_padded = pad15(P)

% pad15 produces a new matrix like P except the number of rows
% and columns are multiples of 15.

[rows,columns,colours] = size(P);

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
% Part (b)
% ==========================================================

function [newB,num_zeros] = process_block(B,tol)

% Convert image block to Fourier domain

F = fft2(double(B));

% Magnitude of coefficients

maxValue = abs(F);

% Find coefficients smaller than tolerance

mask = maxValue < tol;

% Copy Fourier matrix

newF = F;

% Set small coefficients to zero

newF(mask) = 0;

% Inverse transform

newB = ifft2(newF);

% Remove imaginary parts

newB = real(newB);

% Clip values

newB(newB<0)=0;

newB(newB>255)=255;

% Convert back to uint8

newB = uint8(newB);

% Count zeros

num_zeros = sum(mask(:));

end