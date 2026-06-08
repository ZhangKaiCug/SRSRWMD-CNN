function [labe_patch,ww,win_inter,Superpixel_labels]=CSL(Data,P)
%Creat segmentation PATCH
%%Data is the input HSI.
%%Y1 is base image obtained by pca, P is the number of superpixels
%Y1=reshape(Data,row*col,num_feature);
%Y1=normalize(Y1);
%B=pca(Y1);
%Y1=Y1*B;
%Y1=reshape(Y1,row,col);
%[Superpixel_labels,~]=suppixel(Y1,P);

Superpixel_labels = cubseg(Data,P);


[labe_patch,ww]=align_padding2(Superpixel_labels,P);
win_inter = (ww-1)/2;
