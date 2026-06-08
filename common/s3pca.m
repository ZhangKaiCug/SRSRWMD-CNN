function data2 = s3pca(data,labels,Sk,i_row, i_col, i_band)

Results_segment= seg_im_class(data,labels);%图像分离成超像素
Num=size(Results_segment.Y,2);%分离成的超像素个数
for i=1:Num
    Results_segment.Y{1,i} = findConstruct(Results_segment.Y{1,i},Results_segment.cor{1,i},Sk);%像素块内重构像素
    %Results_segment.Y{1,i} = new_findConstruct(Results_segment.Y{1,i},Results_segment.cor{1,i},Sk);%像素块内重构像素
    SWFhsi(Results_segment.index{1,i},:)=Results_segment.Y{1,i};%重新记录到像素级中（145*145，200）
end
data2 = reshape(SWFhsi,i_row*i_col,i_band);