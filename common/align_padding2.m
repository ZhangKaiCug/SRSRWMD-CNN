function [label_patch,ww]=align_padding2(Superpixel_labels,P)
   ww=[];
   for i=0:P-1
      [row , col] = find(Superpixel_labels == i); 
      label_patch{i+1}.a(1,1) = min(row);
      label_patch{i+1}.a(2,1) = min(col);
      label_patch{i+1}.a(1,2) = max(row) ;
      label_patch{i+1}.a(2,2) = max(col);
      label_patch{i+1}.a(3,1) = floor(mean(row)) ;
      label_patch{i+1}.a(3,2) = floor(mean(col));
      www = max([max(row)-min(row)+1,max(col)-min(col)+1]);
      if mod(www,2)==0
          www=www+1;
      end
   
      ww = [ww  www ] ;
      wwwi=(www-1)/2;  
   end
   wi=(ww-1)/2;
   for i=1:P
      ds1= label_patch{i}.a(1,2) -label_patch{i}.a(1,1)+1;
      ds2 = label_patch{i}.a(2,2) -label_patch{i}.a(2,1)+1;
      ds3 = ww(i)-ds1;
      ds4 = ww(i)-ds2;
      ds1 = floor(ds3/2);
      ds2 = floor(ds4/2);
      ds3 = ds3-ds1;
      ds4 = ds4-ds2;
      label_patch{i}.a(1,1) = label_patch{i}.a(1,1) + wi(i) -ds1 ;
      label_patch{i}.a(2,1) = label_patch{i}.a(2,1) + wi(i) -ds2;
      label_patch{i}.a(1,2) = label_patch{i}.a(1,2) + wi(i) +ds3 ;
      label_patch{i}.a(2,2) = label_patch{i}.a(2,2) + wi(i) +ds4;
      
      
      
   end