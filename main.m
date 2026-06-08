Q=15;
Sk=12;
L= 5;
P=120;     
mds=24;
gamma = 0.01;
sample =5;
sz=4;

P0=P;

load('Indian_pines_corrected.mat');
im1 = indian_pines_corrected;
[i_row, i_col, i_band] = size(im1);
im_2d= reshape(im1, i_row*i_col, i_band);%（145，145，200）=》（145*145，200）
load('Indian_pines_gt.mat')
im_gt = indian_pines_gt;
gt2 = reshape(im_gt,i_row*i_col,1);%（145，145）=》（145*145，1）
no_classes = 16;
load('Indian_pines_randp.mat');

addpath(genpath(cd));

data = im1./max(im1(:));

StackFeature= cell(L,1);
%
% RES2
data1 = reshape(data, i_row*i_col, i_band);

temp_band=Q;

data1=PCANorm(data1,temp_band);
tempfeatures=data1;
minw=i_col;
maxw=0;
allw=[];


for i=1:L
	seed=0;
	PT=P*(L+1-i);
	
	[labe_patch,ww,win_inter,Superpixel_labels]=CSL(data,PT);
	[B,I] = sort(win_inter);
    len=floor(length(I)/3);
    
	allw=[max(B(1:len)) max(B(len+1:2*len)) max(B(2*len+1:length(I))) ];
    allwsm=[min(B(1:len)) min(B(len+1:2*len)) min(B(2*len+1:length(I))) ];

	allid.id{1}=I(1:len);
	allid.id{2}=I(len+1:2*len);
	allid.id{3}=I(2*len+1:length(I));

	Features=tempfeatures;
	tempfeatures=reshape(tempfeatures, i_row,i_col,temp_band);
	SFeature=CLDSCpoolRS(tempfeatures,i_row, i_col, temp_band,1,temp_band,PT,labe_patch,ww,win_inter,Superpixel_labels,seed,allw(1),allid.id{1},Sk,mds,sz);


	tempfeatures=SFeature{1}.feature;
	
	Features=[Features tempfeatures];
	tempfeatures=[data1 tempfeatures];
	
	for j=1:2

		tempfeatures=reshape(tempfeatures, i_row,i_col,2*temp_band);
		SFeature=CLDSCpoolRS(tempfeatures,i_row, i_col, 2*temp_band,1,temp_band,PT,labe_patch,ww,win_inter,Superpixel_labels,seed,allw(j+1),allid.id{j+1},Sk,mds,sz);
		tempfeatures=SFeature{1}.feature;
		Features=[Features tempfeatures];
		
		tempfeatures=[data1 tempfeatures];
		
		
    end
	
	StackFeature{i}.feature=PCANorm(Features,temp_band);
	
	tempfeatures=StackFeature{i}.feature;
	temp_band=size(tempfeatures,2);
	data1=tempfeatures;
end

Final_features=SL(data,i_row, i_col,i_band,StackFeature,L,Q);



oas=zeros(100);
kps=zeros(100);	
aas=zeros(100);


for trial0 = 1:10
        	data2 = Final_features;

        	
	
        	
            train_number = ones(1,no_classes)* sample;

        	
        	[train_SL,test_SL,test_number]= GenerateSample(im_gt,train_number,no_classes,rp);
			train_id = train_SL(1,:);
        	train_label = train_SL(2,:);
        	train_sample = data2(train_id,:);
        	
			test_id = test_SL(1,:);
        	test_label = test_SL(2,:);
        	test_sample = data2( test_id ,:);
			
	      
        	cmd = ['-q -c 100000 -g ' num2str(gamma) ' -b 1'];
        	model = svmtrain(train_label', train_sample, cmd);
	
        	[predict_label, AC, prob_values] = svmpredict(test_label',test_sample, model, '-b 1');                    
        	[OA_nn(trial0),kappa_nn(trial0),AA_nn(trial0),CA_nn(:,trial0)] = calcError(test_label-1, predict_label'-1, 1: no_classes);
        	
	
              
end
	
	

oa = mean(OA_nn)
kp =mean(kappa_nn)
aa =mean(AA_nn)


                   

