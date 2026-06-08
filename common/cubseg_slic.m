function [labels, numlabels] = cubseg_slic(indian_pines,cc)


    [M,N,B]=size(indian_pines);
    Y_scale=scaleForSVM(reshape(indian_pines,M*N,B));
    % Y_scale = reshape(indian_pines,M*N,B);
    Y=reshape(Y_scale,M,N,B);
    p = 3;
    
    sigma=0.05;
    K=cc;
    
    
    [Y_pca] = pca(Y_scale, p);
    
    img = im2uint8(reshape(Y_pca', M, N, p));
    
    
    
    [labels, numlabels] = slicmex(double(img),K,50);
    
    
    