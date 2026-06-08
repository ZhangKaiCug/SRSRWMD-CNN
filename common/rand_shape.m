function [x,y]=rand_shape(row,col,csize)
                
                offsets= 2*rand(row,col,csize*csize,2)-1;
                x=[1:col];
                y=[1:row];
                x=repmat(x,row,1);
                y=repmat(y',1,col);
                %x=repmat(x,1,1,csize*csize);
                %y=repmat(y,1,1,csize*csize);
                x=x+offsets(:,:,:,1);
                y=y+offsets(:,:,:,2);
                clear offsets;
                c=[0:csize-1];
                c=repmat(c',1,csize);
                c1=c(:);
                c2=c';
                c2=c2(:);
                clear c;
                c1=reshape(c1,1,1,csize*csize);
                c2=reshape(c2,1,1,csize*csize);
                %c1=repmat(c1,row,col,1);
                %c2=repmat(c2,row,col,1);
                
                x=x+c1;
                y=y+c2;
                x=min(x,col+csize-1);
                y=min(y,row+csize-1);
                x=max(x,1);
                y=max(y,1);
                clear c1 c2;
                x=reshape(x,row*col,csize*csize);
                y=reshape(y,row*col,csize*csize);