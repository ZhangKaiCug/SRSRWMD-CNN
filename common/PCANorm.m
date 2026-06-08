function XPCANorm = PCANorm(X, num_component)

% X  size: num_sample * num_feature
epsilon = 0.01;
X_norm = bsxfun(@minus,X,mean(X));%减均值

Sigma = X_norm'*X_norm/size(X_norm,1);%除方差

[U S V] = svd(Sigma);

XPCANorm = X_norm * U(:,1:num_component);

XPCA_cov = cov(XPCANorm);
[U S V] = svd(XPCA_cov);
whiten_matrix = U * diag(sqrt(1./(diag(S) + epsilon))) * U';
XPCANorm = XPCANorm * whiten_matrix;
XPCANorm = bsxfun(@rdivide,bsxfun(@minus,XPCANorm,mean(XPCANorm,1)),std(XPCANorm,0,1)+epsilon);


% XPCANorm = bsxfun(@rdivide,bsxfun(@minus,XPCANorm,mean(XPCANorm,1)),std(XPCANorm,0,1));

% minZ = min(XPCANorm);
% maxZ = max(XPCANorm);
% XPCANorm = bsxfun(@minus, XPCANorm, minZ);
% XPCANorm = bsxfun(@rdivide, XPCANorm, maxZ-minZ);
end