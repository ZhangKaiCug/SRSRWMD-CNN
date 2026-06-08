function [PC] = S3RE(data,labels,row,col)
    % 
    [M,B]=size(data);
    data=reshape(data,row,col,B);
    
    Results_segment= seg_im_class(data,labels);
    Num=size(Results_segment.Y,2);
    PC=zeros(B,Num);
    for i=1:Num
        Results_segment.Y{1,i} = findConstruct(Results_segment.Y{1,i},Results_segment.cor{1,i},15);
        meanpix=mean(Results_segment.Y{1,i});
        size(meanpix);
        PC(:,i)=meanpix';
        
        % A(Results_segment.index{1,i},:)=Results_segment.Y{1,i};

    end
    
    % PC=A;