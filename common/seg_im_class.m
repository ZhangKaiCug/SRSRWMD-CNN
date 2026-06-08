function Results = seg_im_class(Y,Ln)
[M,N,B]=size(Y);
Y_reshape=reshape(Y,M*N,B);%（145，145，200）=》（145*145，200）
Gt=reshape(Ln,[1,M*N]);%（145，145）=》（1，145*145）
Class=unique(Gt);%（1，128），超像素标签
Num=size(Class,2);
Y=cell(1,Num);
index=cell(1,Num);
for i=1:Num
    Results.index{1,i}=find(Gt==Class(i));
    [m,n] = find(Ln==Class(i));%储存各类超像素的二维索引
    Results.cor{1,i} = [m,n];%记录索引
    Results.Y{1,i} =Y_reshape(find(Gt==Class(i)),:);%记录超像素块内的像素
end
