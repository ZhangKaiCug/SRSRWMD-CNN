function data_normalized = znorm(X)

    % X  size: num_sample * num_feature
    
    % X_norm = bsxfun(@minus,X,mean(X,2));%减均值
    % Sigma=std(X_norm')';
    % size(X_norm);
    % size(Sigma);
    data_normalized = bsxfun(@rdivide,bsxfun(@minus,X',mean(X',1)),std(X',0,1));
    data_normalized =data_normalized';
    % data_normalized = X_norm ./ Sigma;
    % data_normalized = bsxfun(@rdivide,X_norm,norm(X,2));
    % data_normalized = bsxfun(@rdivide,bsxfun(@minus,X,mean(X,2)),std(X,1,2));
   
    % data_normalized = data_normalized';
    % Sigma = X_norm'*X_norm/size(X_norm,1);%除方差