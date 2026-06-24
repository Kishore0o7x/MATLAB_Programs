[filename, pathname] = uigetfile({'*.jpg;*.png;*.bmp'}, 'Select a Grayscale Image');
img = imread(fullfile(pathname, filename));
if size(img,3) == 3
    img = rgb2gray(img);
end
figure, imshow(img), title('Original Image');
smooth = imgaussfilt(img, 1);
figure, imshow(smooth), title('Smoothed (Gaussian Blur)');
h_sharp = [0 -1 0; -1 5 -1; 0 -1 0];
sharpen = imfilter(img, h_sharp);
figure, imshow(sharpen), title('Sharpened Image');
gamma = 1.5;
gamma_corrected = imadjust(img, [], [], gamma);
figure, imshow(gamma_corrected), title('Gamma Corrected (γ=1.5)');
