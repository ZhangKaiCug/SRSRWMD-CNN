function [train_SL,test_SL,test_number]= GenerateSample(labels,train_number,no_classes,rp)
rng(98);
%description:generate training sampels and test samples roundly;
%input:
%      labels:ground truth 
%      train_number:training samples per class
%      no_classes:number of class
%output:
%      train_SL:the index and label of selected training samples
%      test_SL:the index and label of selected test samples

labels = double(labels); % for PU data

Train_Label = [];
Train_index = [];
count=[];
for ii = 1: no_classes
    
    ii = double(ii); % for PU data
    
   index_ii =  find(labels == ii);
   count =[count,length(index_ii)];
   class_ii = ones(length(index_ii),1)* ii;
   Train_Label = [Train_Label class_ii'];
   Train_index = [Train_index index_ii'];   
end
trainall = zeros(2,length(Train_index));
trainall(1,:) = Train_index;
trainall(2,:) = Train_Label;

indexes =[];
te_id =[];
all_sample = [];
for i = 1: no_classes
  W_Class_Index = find(Train_Label == i);
  all_sample = [all_sample,length(W_Class_Index)];
  Random_num = randperm(length(W_Class_Index));
  Random_Index = W_Class_Index(Random_num);
  if length(Random_num) <= train_number(i)
        train_number(i)=floor(0.75*length(Random_num));
  end
  Tr_Index = Random_Index(1:train_number(i));
  indexes = [indexes Tr_Index];
  Te_Index = Random_Index(train_number(i)+1: all_sample(i));
  te_id = [te_id  Te_Index];

end   
test_number = all_sample -  train_number;
indexes = indexes';
train_SL = trainall(:,indexes);

te_id = te_id';
test_SL = trainall(:,te_id);

%test_SL = trainall;
%test_SL(:,indexes) = [];
end
