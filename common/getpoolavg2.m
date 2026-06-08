function [allpool] = getpoolavg2(sppool,L,allw)
    allpool= cell(7,1);
    [B,I] = sort(allw);
    len=floor(length(I)/7);
    for i=1:7
        allpool{i}.count=0;
    end
    PT=0;
    for i =1:L
        P=sppool{i}.P;
        
        for j=1:P
            tempi=find(I==PT+j);
            ti=floor((tempi-1)/len)+1;
            if ti>7
                ti=7;
            end
            allpool{ti}.count=allpool{ti}.count+1;
            allpool{ti}.labe_patch{allpool{ti}.count}=sppool{i}.labe_patch{j};
            allpool{ti}.ww{allpool{ti}.count}=sppool{i}.ww(j);
            allpool{ti}.win_inter{allpool{ti}.count}=sppool{i}.win_inter(j);
            allpool{ti}.labels{allpool{ti}.count}=sppool{i}.labels;
            allpool{ti}.ind{allpool{ti}.count}=j;
        end
        PT=PT+P;
    end
end