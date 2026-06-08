function [minpool,midpool,maxpool] = getpool(sppool,L,minw,maxw)
    deltaw=floor((maxw-minw)/3);
    threshold1=minw+deltaw;
    threshold2=threshold1+deltaw;
    minpool.count=0;
    midpool.count=0;
    maxpool.count=0;

    for i =1:L
        P=sppool{i}.P;
        for j=1:P
            if sppool{i}.win_inter(j)<=threshold1
                minpool.count=minpool.count+1;
                minpool.labe_patch{minpool.count}=sppool{i}.labe_patch{j};
                minpool.ww{minpool.count}=sppool{i}.ww(j);
                minpool.win_inter{minpool.count}=sppool{i}.win_inter(j);
                minpool.labels{minpool.count}=sppool{i}.labels;
                minpool.ind{minpool.count}=j;
            elseif sppool{i}.win_inter(j)<=threshold2
                midpool.count=midpool.count+1;
                midpool.labe_patch{midpool.count}=sppool{i}.labe_patch{j};
                midpool.ww{midpool.count}=sppool{i}.ww(j);
                midpool.win_inter{midpool.count}=sppool{i}.win_inter(j);
                midpool.labels{midpool.count}=sppool{i}.labels;
                midpool.ind{midpool.count}=j;
            else
                maxpool.count=maxpool.count+1;
                maxpool.labe_patch{maxpool.count}=sppool{i}.labe_patch{j};
                maxpool.ww{maxpool.count}=sppool{i}.ww(j);
                maxpool.win_inter{maxpool.count}=sppool{i}.win_inter(j);
                maxpool.labels{maxpool.count}=sppool{i}.labels;
                maxpool.ind{maxpool.count}=j;
            end
        end
    end
end
