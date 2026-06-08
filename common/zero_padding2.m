function [cent,map]=zero_padding2(X,ind,labe_patch,labels,w,num_PC,win_inter,label)
    
    map = zeros(w,w);
    [row,col] = find(labels == label-1);
    cent = zeros(length(row),num_PC);
    row= row+win_inter;
    col= col+win_inter;
    
    
    len = length(row);
    for i =  1:len
        map(row(i)-labe_patch{ind}.a(1,1)+1,col(i)-labe_patch{ind}.a(2,1)+1) =1;
        cent(i,:)=X(row(i),col(i),:);
    end
    map=find(map==1);



