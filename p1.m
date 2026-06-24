img = imread('images.jpg');
img = rgb2gray(img);
img = imresize(img,[20 20]);
x = 8;
y = 8;
p = img(x,y);
disp('Center Pixel Value:');
disp(p);
N4 = [img(x-1,y), 
    img(x+1,y), 
    img(x,y-1), 
    img(x,y+1)];
disp('4-Neighborhood Pixels:');
disp(N4);
N8 = [img(x-1,y-1) img(x-1,y) img(x-1,y+1) ...
    img(x,y-1)               img(x,y+1) ...
    img(x+1,y-1) img(x+1,y) img(x+1,y+1)];
disp('8-Neighborhood Pixels:');
disp(N8);
