function StackFeature=CLDSCpoolRS(Data,row,col,num_feature,Layernum,num_PC,P,labe_patch,w,win_inter,label,seeds,win_inter1,randix,Sk,mds,sz)
    %%Convolution layers of DIKS.
    l=1;
   
    rng(seeds);
    rdl=length(randix);
    csl=Sk;
    if rdl<Sk
        csl=rdl;
    end
   
    temprp=randperm(rdl);
    temprp=randix(temprp);
    StackFeature= cell(Layernum,1);
    labels = reshape(label,row*col,1);
    if max(labels)==9
        k=13;
    else
        k=15;
    end

        disp(['Extracting the features of the ',num2str(l),'th layer...']);
        wm=max(w);
        wim=max(win_inter);

           
    
            XPCA=Data;
    
            StackFeature{l}.feature =[];

            resu1=[];
            rp=1;
               
                tem=zeros(2*win_inter1+1,2*win_inter1+1,num_feature,1);  
                temax=zeros(2*win_inter1+1,2*win_inter1+1,num_feature,1);

                win_intersm=0;
               rw = rand_walk(2*win_inter1+1,mds,sz);
                for rp2=1:csl
                    result2=zeros(row*col,num_feature);
                    if rp2>P
                        break
                    end
                    i=temprp(mod(rp2-1,rdl)+1);
                    X_extension = MirrowCut(XPCA,win_inter(i)); 

                    clear tempt

                    
                    %% rwc

                    [tem1,map]= zero_padding2( X_extension ,i,labe_patch,label,w(i),num_feature,win_inter(i),i);

                    tem1 =rand_core2(tem1,win_inter(i),win_inter1,num_feature,rw,map);
                    
                    %%



                    X_extension = MirrowCut(XPCA,win_inter1);
                   

                    
                    result=extract_featuresDSC(X_extension,tem1(:));

                    resu1=[resu1 result];
                end
                clear rw

                clear XPCA;
             
           
        StackFeature{l}.feature=resu1;
        
       
        
        StackFeature{l}.feature=Relu(StackFeature{l}.feature);
        if size(StackFeature{l}.feature,2)>num_PC
        
        StackFeature{l}.feature=PCANorm(StackFeature{l}.feature,num_PC);
        end
        
        clear StackFeature{l}.centroids StackFeature{l}.centroids2 StackFeature{l}.centroids3 resu1;
        end
