function data_feature = Relu(Z)

% Z = -bsxfun(@minus, XC,0.5*CC);%z :m*K
mu = mean(Z, 2);
%if strcmp(ActivationFunction,'Relu')
    data_feature = max(bsxfun(@minus, Z, mu), 0);%Relu
%elseif strcmp(ActivationFunction,'LeakyRelu')
%    data_feature = max(bsxfun(@minus, Z, mu), 0.01.*bsxfun(@minus, Z, mu));%LeakyReLU
%else 
%    error('Error ActivationFunction');
%end

% data_feature = max(bsxfun(@minus, Z, mu), 0);%Relu
% data_feature = max(bsxfun(@minus, Z, mu), 0.01.*bsxfun(@minus, Z, mu));%LeakyReLU
% data_feature = max(bsxfun(@minus, Z, mu), 1.6.*(exp(bsxfun(@minus, Z, mu))-1));%ELU

% CC = sum(centroids.^2);
% Z = bsxfun(@plus, -2*XC,CC);%z :m*K
% mu = mean(Z, 2);
% data_feature = max(bsxfun(@minus, mu, Z), 0);
