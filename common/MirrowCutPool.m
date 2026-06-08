function X_extension = MirrowCutPool(X,hw)

% X  size: row * column * num_feature
hw=hw+1;
[row col num_feature] = size(X);
row1=row;
col1=col;
drow=0;
dcol=0;
X_extension1=X;
while row1<row+2*hw || col1<col+2*hw
	X_extension = gpuArray(zeros(3*row1,3*col1,num_feature));
	for i=1:num_feature
    	lr = fliplr(X_extension1(:,:,i));%矩阵左右翻转
    	ud = flipud(X_extension1(:,:,i));%矩阵上下翻转
    	lrud = fliplr(ud);%ud矩阵左右翻转
    
   	X_extension(:,:,i) = [lrud ud lrud; lr X_extension1(:,:,i) lr; lrud ud lrud];
	end
	drow=drow+row1;
	dcol=dcol+col1;
	row1=row1*3;
	col1=col1*3;
	X_extension1=X_extension;
end

X_extension = X_extension(drow+1-hw:drow+row+hw,dcol+1-hw:dcol+col+hw,:);%扩展hw个像素
%cores=gpuArray(ones(3,3,num_feature));
cores=[1 2 1];
cores=cores'*cores;
cores=repmat(cores,1,1,num_feature);
cores=gpuArray(cores);
X_extension =extract_featuresDSC(X_extension,cores(:));
X_extension =X_extension ./16;
X_extension =reshape(X_extension,row+2*hw-2, col+2*hw-2,num_feature);
end
