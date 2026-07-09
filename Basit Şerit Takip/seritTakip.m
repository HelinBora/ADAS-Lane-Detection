clc; clear;
v = VideoReader('test_video.mp4'); 
while hasFrame(v)
    videoFrame = readFrame(v);

    grayFrame = rgb2gray(videoFrame);
    
    edges = edge(grayFrame, 'canny'); % Kirli görüntüleri, matematiksel olarak iþlenebilir net bir þablona dönüþtürmek için Canny
    
    % ROI Maskesi Oluþturma
    [rows, cols] = size(edges);
    mask = zeros(rows, cols);

    roi = [rows, 0; rows, cols; rows/2, cols/2]; 
    mask = roipoly(edges, [0, cols, cols/2], [rows, rows, rows/2]);
    
    maskedEdges = edges & mask; 
    
    % Çizgileri bul
    [H, theta, rho] = hough(maskedEdges);
    peaks = houghpeaks(H, 20); 
    lines = houghlines(maskedEdges, theta, rho, peaks, 'MinLength', 50);
    
    imshow(videoFrame); hold on;
    for k = 1:length(lines)
        xy = [lines(k).point1; lines(k).point2];
        plot(xy(:,1), xy(:,2), 'LineWidth', 4, 'Color', 'green');
    end
    hold off;
    
    pause(1/v.FrameRate);
end