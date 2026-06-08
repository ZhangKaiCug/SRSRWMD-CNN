function cores =rand_core2(cent,w,wb,num_PC,rw,map)
    rng(0);
    %% 随机游走分配
    dw=wb-w;
    ind=[1:(wb*2+1)*(wb*2+1)];
    ind=reshape(ind,(wb*2+1),(wb*2+1));
    ind=ind(dw+1:dw+2*w+1,dw+1:dw+2*w+1);
    ind=reshape(ind,(w*2+1)*(w*2+1),1);
 
    ind=ind(map);
    cores = zeros((wb*2+1)*(wb*2+1),num_PC);
    rw=rw(ind,:);
    mapping =rand_alloc(length(map),(wb*2+1)*(wb*2+1),rw);
    for i=1:length(map)
        
        cores(mapping(i),:)=cent(i,:);
    end
    % cores=rw'*cent;
    
    cores=reshape(cores,(wb*2+1),(wb*2+1),num_PC);
    