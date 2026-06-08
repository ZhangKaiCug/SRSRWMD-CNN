function cent=zero_padding(X,ind,labe_patch,labels,w,num_PC,win_inter,label)
cent = zeros(w,w,num_PC,1);

[row,col] = find(labels == label-1);
row= row+win_inter;
col= col+win_inter;


len = length(row);
for i =  1:len
    cent(row(i)-labe_patch{ind}.a(1,1)+1,col(i)-labe_patch{ind}.a(2,1)+1,:,1) = X(row(i),col(i),:);
end
% function cent=zero_padding(X,ind,labe_patch,labels,w,num_PC,win_inter)

%     cent = zeros(w,w,num_PC,1);
%     [row,col] = find(labels == ind-1);
%     row= row+win_inter;
%     col= col+win_inter;
%     len = length(row);
%     for i =  1:len
%         cent(row(i)-labe_patch{ind}.a(1,1)+1,col(i)-labe_patch{ind}.a(2,1)+1,:,1) = X(row(i),col(i),:);
%     end
% end



