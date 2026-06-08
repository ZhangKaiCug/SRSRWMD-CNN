function XPCANorm = PCAN(X, num_component)

% X  size: num_sample * num_feature

X_norm = bsxfun(@minus,X,mean(X));%减均值

Sigma = X_norm'*X_norm/size(X_norm,1);%除方差

[U S V] = svd(Sigma);

XPCANorm = X_norm * U(:,1:num_component);
