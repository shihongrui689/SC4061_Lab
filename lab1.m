%% Lab 1 Point Processing + Spatial Filtering + Frequency Filtering + Imaging Geometry



%% 2.1 Contrast Stretching

%% (a) Read the image
Pc = imread('mrt-train.jpg');
whos Pc
% Convert the RGB image to grayscale
P = rgb2gray(Pc);

% (b) Display the grayscale image
figure;
imshow(P);
title('Original Grayscale Image');

%% (c) Check minimum and maximum intensities
min_intensity = min(P(:));
max_intensity = max(P(:));

disp(min_intensity);
disp(max_intensity);

%% (d) Contrast stretching

P2 = double(P) - double(min_intensity);
P2 = P2 * 255 / double(max_intensity - min_intensity);

% Check the new intensity range
min(P2(:))
max(P2(:))

%% (e) Display the contrast-stretched image

figure;
imshow(P2, []);
title('Contrast-Stretched Image');

%% Compare original and contrast-stretched images

figure;

subplot(1,2,1);
imshow(P);
title('Original Grayscale Image');

subplot(1,2,2);
imshow(P2, []);
title('Contrast-Stretched Image');
exportgraphics(gcf, '2_1_contrast_stretching.png', 'Resolution', 300);





%% 2.2 Histogram Equalization

%% (a) Histograms of original image

figure;

subplot(1,2,1);
imhist(P, 10);
title('Original Image - 10 Bins');

subplot(1,2,2);
imhist(P, 256);
title('Original Image - 256 Bins');

exportgraphics(gcf, '2_2a_original_histograms.png', 'Resolution', 300);

%% (b) Histogram equalization

P3 = histeq(P, 255);

figure;

subplot(1,2,1);
imshow(P);
title('Original Image');

subplot(1,2,2);
imshow(P3);
title('Histogram-Equalized Image');

exportgraphics(gcf, '2_2b_histogram_equalization.png', 'Resolution', 300);

% Histograms after equalization

figure;

subplot(1,2,1);
imhist(P3, 10);
title('Equalized Image - 10 Bins');

subplot(1,2,2);
imhist(P3, 256);
title('Equalized Image - 256 Bins');

exportgraphics(gcf, '2_2b_equalized_histograms.png', 'Resolution', 300);

%% 2.2(c) Histogram equalization for the second time

P4 = histeq(P3, 255);

figure;

subplot(1,2,1);
imhist(P3, 256);
title('After First Equalization - 256 Bins');

subplot(1,2,2);
imhist(P4, 256);
title('After Second Equalization - 256 Bins');

exportgraphics(gcf, '2_2c_second_equalization_histograms.png', 'Resolution', 300);

%% Compare first and second equalization

figure;

subplot(1,2,1);
imshow(P3);
title('After First Equalization');

subplot(1,2,2);
imshow(P4);
title('After Second Equalization');

exportgraphics(gcf, '2_2c_second_equalization_images.png', 'Resolution', 300);





%% 2.3 Linear Spatial Filtering

%% (a) Generate two 5x5 Gaussian filters

[x, y] = meshgrid(-2:2, -2:2);

% Gaussian filter with sigma = 1.0
sigma1 = 1.0;
h1 = (1 / (2*pi*sigma1^2)) * ...
    exp(-(x.^2 + y.^2) / (2*sigma1^2));
h1 = h1 / sum(h1(:));

% Gaussian filter with sigma = 2.0
sigma2 = 2.0;
h2 = (1 / (2*pi*sigma2^2)) * ...
    exp(-(x.^2 + y.^2) / (2*sigma2^2));
h2 = h2 / sum(h2(:));

% Check normalization
sum_h1 = sum(h1(:))
sum_h2 = sum(h2(:))

% Display the filters as 3D graphs
figure;

subplot(1,2,1);
mesh(h1);
title('5x5 Gaussian Filter, \sigma = 1.0');
xlabel('x');
ylabel('y');
zlabel('Weight');

subplot(1,2,2);
mesh(h2);
title('5x5 Gaussian Filter, \sigma = 2.0');
xlabel('x');
ylabel('y');
zlabel('Weight');

exportgraphics(gcf, '2_3a_gaussian_filters.png', 'Resolution', 300);

%% 2.3(b) Image with Gaussian noise

Pgn = imread('lib-gn.jpg');

% Convert to grayscale if necessary
if size(Pgn, 3) == 3
    Pgn = rgb2gray(Pgn);
end

figure;
imshow(Pgn);
title('Image with Gaussian Noise');

exportgraphics(gcf, '2_3b_gaussian_noise.png', 'Resolution', 300);

%% 2.3(c) Gaussian filtering of Gaussian noise

Pgn_double = double(Pgn);

% Filter using sigma = 1.0
Pgn_h1 = conv2(Pgn_double, h1, 'same');

% Filter using sigma = 2.0
Pgn_h2 = conv2(Pgn_double, h2, 'same');

figure;

subplot(1,3,1);
imshow(Pgn, []);
title('No Filtering');

subplot(1,3,2);
imshow(Pgn_h1, []);
title('Gaussian Filter, \sigma = 1.0');

subplot(1,3,3);
imshow(Pgn_h2, []);
title('Gaussian Filter, \sigma = 2.0');

exportgraphics(gcf, '2_3c_gaussian_noise_filtering.png', 'Resolution', 300);

%% 2.3(d)(e) Gaussian filtering of speckle noise

Psp = imread('lib-sp.jpg');

% Convert to grayscale if necessary
if size(Psp, 3) == 3
    Psp = rgb2gray(Psp);
end

Psp_double = double(Psp);

% Apply the two Gaussian filters
Psp_h1 = conv2(Psp_double, h1, 'same');
Psp_h2 = conv2(Psp_double, h2, 'same');

% Compare the results
figure;

subplot(1,3,1);
imshow(Psp, []);
title('No Filtering');

subplot(1,3,2);
imshow(Psp_h1, []);
title('Gaussian Filter, \sigma = 1.0');

subplot(1,3,3);
imshow(Psp_h2, []);
title('Gaussian Filter, \sigma = 2.0');

exportgraphics(gcf, '2_3de_speckle_noise_filtering.png', 'Resolution', 300);





%% 2.4 Median Filtering

%% Median filtering of Gaussian noise

% Apply median filters
Pgn_med3 = medfilt2(Pgn, [3 3]);
Pgn_med5 = medfilt2(Pgn, [5 5]);

% Compare the results
figure;

subplot(1,3,1);
imshow(Pgn);
title('No Filtering');

subplot(1,3,2);
imshow(Pgn_med3);
title('Median Filter, 3x3');

subplot(1,3,3);
imshow(Pgn_med5);
title('Median Filter, 5x5');

exportgraphics(gcf, '2_4_gaussian_noise_median_filtering.png', 'Resolution', 300);

%% Median filtering of speckle noise

% Apply median filters
Psp_med3 = medfilt2(Psp, [3 3]);
Psp_med5 = medfilt2(Psp, [5 5]);

% Compare the results
figure;

subplot(1,3,1);
imshow(Psp);
title('No Filtering');

subplot(1,3,2);
imshow(Psp_med3);
title('Median Filter, 3x3');

subplot(1,3,3);
imshow(Psp_med5);
title('Median Filter, 5x5');

exportgraphics(gcf, '2_4_speckle_noise_median_filtering.png', 'Resolution', 300);





%% 2.5 Suppressing Noise Interference Patterns

%% (a) Display the image with interference

Pint = imread('pck-int.jpg');

if size(Pint, 3) == 3
    Pint = rgb2gray(Pint);
end

figure;
imshow(Pint);
title('Image with Interference Pattern');

exportgraphics(gcf, '2_5a_interference_image.png', 'Resolution', 300);

%% (b) Fourier transform and power spectrum

% Compute the 2D Fourier transform
F = fft2(double(Pint));

% Compute the power spectrum
S = abs(F).^2;

% Display the shifted power spectrum
figure;
imagesc(fftshift(S.^0.1));
axis image;
colormap('default');
colorbar;
title('Shifted Power Spectrum');

exportgraphics(gcf, '2_5b_shifted_power_spectrum.png', 'Resolution', 300);

%% 2.5(c) Unshifted power spectrum

figure;
imagesc(S.^0.1);
axis image;
colormap('default');
colorbar;
title('Unshifted Power Spectrum');

exportgraphics(gcf, '2_5c_unshifted_power_spectrum.png', 'Resolution', 300);

%% Measure the two interference peaks

figure;
imagesc(S.^0.1);
axis image;
colormap('default');
colorbar;
title('Click the Two Interference Peaks');

[x_peak, y_peak] = ginput(2);

x_peak = round(x_peak)
y_peak = round(y_peak)

%% 2.5(d) Remove the interference frequency peaks

% Keep the original Fourier transform
F_filtered = F;

% Peak 1: (x, y) = (9, 241)
F_filtered(241-2:241+2, 9-2:9+2) = 0;

% Peak 2: (x, y) = (249, 17)
F_filtered(17-2:17+2, 249-2:249+2) = 0;

% Recompute the power spectrum
S_filtered = abs(F_filtered).^2;

% Display before and after filtering
figure;

subplot(1,2,1);
imagesc(S.^0.1);
axis image;
colormap('default');
title('Before Removing Peaks');

subplot(1,2,2);
imagesc(S_filtered.^0.1);
axis image;
colormap('default');
title('After Removing Peaks');

exportgraphics(gcf, '2_5d_power_spectrum_after_filtering.png', ...
    'Resolution', 300);

%% 2.5(e) Reconstruct the filtered image

P_filtered = real(ifft2(F_filtered));

figure;

subplot(1,2,1);
imshow(Pint, []);
title('Original Image with Interference');

subplot(1,2,2);
imshow(P_filtered, []);
title('After Frequency Filtering');

exportgraphics(gcf, '2_5e_interference_removal.png', ...
    'Resolution', 300);

%% Further improvement - try 7x7 regions

F_improved = F;

% Remove 7x7 neighbourhood around peak 1
F_improved(241-3:241+3, 9-3:9+3) = 0;

% Remove 7x7 neighbourhood around peak 2
F_improved(17-3:17+3, 249-3:249+3) = 0;

% Reconstruct image
P_improved = real(ifft2(F_improved));

figure;

subplot(1,3,1);
imshow(Pint, []);
title('Original');

subplot(1,3,2);
imshow(P_filtered, []);
title('5x5 Removal');

subplot(1,3,3);
imshow(P_improved, []);
title('7x7 Removal');

exportgraphics(gcf, '2_5e_improved_frequency_filtering.png', ...
    'Resolution', 300);

%% 2.5(f) Free the primate

% Read the caged primate image
Pcage = imread('primate-caged.jpg');

% Convert to grayscale if necessary
if size(Pcage, 3) == 3
    Pcage = rgb2gray(Pcage);
end

% Display original image
figure;
imshow(Pcage);
title('Original Caged Primate');

exportgraphics(gcf, '2_5f_original_caged_primate.png', ...
    'Resolution', 300);

% Compute Fourier transform
F_cage = fft2(double(Pcage));

% Compute power spectrum
S_cage = abs(F_cage).^2;

% Display shifted power spectrum
figure;
imagesc(fftshift(S_cage.^0.1));
axis image;
colormap('default');
colorbar;
title('Shifted Power Spectrum of Caged Primate');

exportgraphics(gcf, '2_5f_caged_primate_spectrum.png', ...
    'Resolution', 300);

%% Select fence-related frequency peaks

F_cage_shift = fftshift(F_cage);

figure;
imagesc(log(1 + abs(F_cage_shift)));
axis image;
colormap('default');
colorbar;
title('Select Fence Frequency Peaks');

% Select 4 prominent peaks caused by the fence
[x_peak, y_peak] = ginput(4);

x_peak = round(x_peak)
y_peak = round(y_peak)

exportgraphics(gcf, '2_5f_selected_fence_peaks.png', ...
    'Resolution', 300);

%% First attempt - remove four fence frequency peaks

% Make a copy of the shifted Fourier transform
F_cage_filtered = F_cage_shift;

% Remove a 5x5 region around each selected peak
for k = 1:length(x_peak)

    x = x_peak(k);
    y = y_peak(k);

    F_cage_filtered(y-2:y+2, x-2:x+2) = 0;

end

% Display spectrum before and after filtering
figure;

subplot(1,2,1);
imagesc(log(1 + abs(F_cage_shift)));
axis image;
colormap('default');
colorbar;
title('Before Removing Fence Frequencies');

subplot(1,2,2);
imagesc(log(1 + abs(F_cage_filtered)));
axis image;
colormap('default');
colorbar;
title('After Removing Fence Frequencies');

exportgraphics(gcf, '2_5f_fence_spectrum_removal.png', ...
    'Resolution', 300);

% Shift spectrum back
F_cage_filtered_unshift = ifftshift(F_cage_filtered);

% Inverse Fourier transform
Pcage_filtered = real(ifft2(F_cage_filtered_unshift));

% Compare original and filtered images
figure;

subplot(1,2,1);
imshow(Pcage, []);
title('Original Caged Primate');

subplot(1,2,2);
imshow(Pcage_filtered, []);
title('After Fence Frequency Removal');

exportgraphics(gcf, '2_5f_first_attempt.png', ...
    'Resolution', 300);

%% Further improvement

% Show spectrum after removing the first four peaks
figure;
imagesc(log(1 + abs(F_cage_filtered)));
axis image;
colormap('default');
colorbar;
title('Select Additional Fence Frequency Peaks');

% Select another symmetric pair of fence peaks
[x_peak2, y_peak2] = ginput(2);

x_peak2 = round(x_peak2)
y_peak2 = round(y_peak2)

%% Further improvement

% Read original image again
cage_original = imread('primate-caged.jpg');

% Convert to grayscale if necessary
if size(cage_original, 3) == 3
    cage_original = rgb2gray(cage_original);
end

% Start from the spectrum after the first removal
F_cage_improved = F_cage_filtered;

% Remove 5x5 regions around the two additional peaks
half_size = 2;

for k = 1:length(x_peak2)
    x = x_peak2(k);
    y = y_peak2(k);

    F_cage_improved(y-half_size:y+half_size, ...
                    x-half_size:x+half_size) = 0;
end

% Transform back to spatial domain
cage_improved = real(ifft2(ifftshift(F_cage_improved)));

% Display comparison
figure;

subplot(1,3,1);
imshow(cage_original, []);
title('Original');

subplot(1,3,2);
imshow(Pcage_filtered, []);
title('First Attempt');

subplot(1,3,3);
imshow(cage_improved, []);
title('Improved Result');

% Export
exportgraphics(gcf, '2_5f_improved_result.png', 'Resolution', 300);





%% 2.6 Undoing Perspective Distortion of Planar Surface

%% 2.6(a) Read and display the book image

Pbook = imread('book.jpg');

figure;
imshow(Pbook);
title('Original Slanted View of Book');

exportgraphics(gcf, '2_6a_original_book.png', 'Resolution', 300);

%% 2.6(b) Select the four corners of the book

figure;
imshow(Pbook);
title('Click 4 Book Corners: TL -> TR -> BR -> BL');

[X, Y] = ginput(4);

X = round(X)
Y = round(Y)

% Desired coordinates of the A4 book
% Scale: 1 pixel = 1 mm
x = [0; 210; 210; 0];
y = [0; 0; 297; 297];

disp('Desired x coordinates:');
disp(x);

disp('Desired y coordinates:');
disp(y);

%% 2.6(c) Compute the projective transformation

A = zeros(8,8);
v = zeros(8,1);

for i = 1:4
    A(2*i-1,:) = [X(i), Y(i), 1, 0, 0, 0, ...
        -x(i)*X(i), -x(i)*Y(i)];

    A(2*i,:) = [0, 0, 0, X(i), Y(i), 1, ...
        -y(i)*X(i), -y(i)*Y(i)];

    v(2*i-1) = x(i);
    v(2*i)   = y(i);
end

% Solve Au = v
u = A \ v;

% Convert the 8 parameters into the 3x3 projective matrix
U = reshape([u; 1], 3, 3)';

disp('Projective transformation matrix U:');
disp(U);

% Verify the transformation using the original four corners
w = U * [X'; Y'; ones(1,4)];

% Convert homogeneous coordinates back to normal coordinates
w = w ./ (ones(3,1) * w(3,:));

disp('Transformed corner coordinates:');
disp(w);

%% 2.6(d)(e) Warp the image using the projective transformation

T = maketform('projective', U');

P2 = imtransform(Pbook, T, ...
    'XData', [0 210], ...
    'YData', [0 297]);

figure;
imshow(P2);
title('Perspective Corrected Image');

exportgraphics(gcf, '2_6d_perspective_corrected.png', 'Resolution', 300);

%% 2.6(f) Identify the large pink rectangular area

% Convert the perspective-corrected image to HSV
P2_hsv = rgb2hsv(P2);

H = P2_hsv(:,:,1);
S = P2_hsv(:,:,2);
V = P2_hsv(:,:,3);

% Threshold for pink / reddish region
pinkMask = ((H < 0.08) | (H > 0.95)) & ...
    (S > 0.20) & ...
    (V > 0.35);

% Remove small isolated regions
pinkMask = bwareaopen(pinkMask, 20);

% Fill small holes
pinkMask = imfill(pinkMask, 'holes');

% Find connected regions
stats = regionprops(pinkMask, ...
    'Area', 'BoundingBox', 'Centroid');

% Find the largest detected pink region
areas = [stats.Area];
[~, idx] = max(areas);

% Display the detected region
figure;
imshow(P2);
hold on;

rectangle('Position', stats(idx).BoundingBox, ...
    'EdgeColor', 'r', ...
    'LineWidth', 2);

plot(stats(idx).Centroid(1), stats(idx).Centroid(2), ...
    'r+', 'MarkerSize', 12, 'LineWidth', 2);

title('Detected Pink Rectangular Area');

hold off;

% Save the figure
exportgraphics(gcf, '2_6f_detected_pink_area.png', 'Resolution', 300);





%% 2.7 Code Two Perceptrons

%% 2.7(a) Perceptron - Algorithm 1

% Training samples from lecture slides
x1 = [3; 3; 1];      % belongs to C1
x2 = [1; 1; 1];      % belongs to C2

alpha = 1;

% Initial weight
w = [0; 0; 0];

% Store weights for observation
W = w;

% Repeat the two samples
for k = 1:20

    if mod(k,2) == 1
        xk = x1;
        class = 1;
    else
        xk = x2;
        class = 2;
    end

    result = w' * xk;

    % Algorithm 1 from lecture slides
    if class == 1 && result <= 0
        w = w + alpha*xk;

    elseif class == 2 && result >= 0
        w = w - alpha*xk;
    end

    W(:,end+1) = w;

    fprintf('k = %d, w = [%g %g %g]^T\n', ...
        k, w(1), w(2), w(3));
end

disp('Final weight using Algorithm 1:');
disp(w);

%% 2.7(b) Perceptron - Algorithm 2

% Training samples from lecture slides
x1 = [3; 3; 1];      % C1
x2 = [1; 1; 1];      % C2

% Desired outputs
r1 = 1;
r2 = -1;

% Use a small learning rate for stable convergence
alpha2 = 0.05;

% Initial weight
w2 = [0; 0; 0];

% Store weights
W2 = w2;

for k = 1:100

    if mod(k,2) == 1
        xk = x1;
        rk = r1;
    else
        xk = x2;
        rk = r2;
    end

    % Current output
    output = w2' * xk;

    % Algorithm 2 from lecture slides
    w2 = w2 + alpha2 * (rk - output) * xk;

    W2(:,end+1) = w2;
end

disp('Final weight using Algorithm 2:');
disp(w2);

disp('Outputs for the two training samples:');
disp([w2' * x1, w2' * x2]);

%% 2.7(c) Compare the two perceptron algorithms

% Final weight from Algorithm 1
w1 = w;

% Plot the two training samples
figure;
hold on;
grid on;

plot(3, 3, 'bo', 'MarkerSize', 10, 'LineWidth', 2);
plot(1, 1, 'rx', 'MarkerSize', 10, 'LineWidth', 2);

% x1 range for plotting decision boundaries
xx = 0:0.01:4;

% Algorithm 1:
% w1(1)*x + w1(2)*y + w1(3) = 0
yy1 = -(w1(1)*xx + w1(3)) / w1(2);

% Algorithm 2
yy2 = -(w2(1)*xx + w2(3)) / w2(2);

plot(xx, yy1, 'b-', 'LineWidth', 2);
plot(xx, yy2, 'r--', 'LineWidth', 2);

xlabel('x_1');
ylabel('x_2');

title('Comparison of Two Perceptron Algorithms');

legend('C_1: (3,3)', ...
    'C_2: (1,1)', ...
    'Algorithm 1', ...
    'Algorithm 2', ...
    'Location', 'best');

xlim([0 4]);
ylim([0 4]);

hold off;

exportgraphics(gcf, ...
    '2_7_perceptron_comparison.png', ...
    'Resolution', 300);


%% THE END