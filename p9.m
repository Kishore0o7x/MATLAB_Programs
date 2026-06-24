[fn,pn] = uigetfile({'*.jpg;*.png;*.bmp'}, 'Select an image');
img = imread(fullfile(pn,fn));
gray = rgb2gray(img); 

edges_sobel = edge(gray, 'sobel');

edges_prewitt = edge(gray, 'prewitt');

edges_roberts = edge(gray, 'roberts');

subplot(2,2,1), imshow(gray), title('Original Grayscale');
subplot(2,2,2), imshow(edges_sobel), title('Sobel Edges');
subplot(2,2,3), imshow(edges_prewitt), title('Prewitt Edges');
subplot(2,2,4), imshow(edges_roberts), title('Roberts Edges');
