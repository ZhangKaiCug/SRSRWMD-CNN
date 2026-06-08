function [X_temp] = findConstruct(X,index,k)
    if index==0
        index=X;
    end
    if k>=size(X,1)%最近邻个数大于超像素内像素个数
        k=size(X,1)-1;
    end
    [n m] = size(X);%n 像素个数，m维度
    X_temp = zeros(n,m);
    for i=1:n
        dd=EuDist2(index(i,:),index);%计算超像素块内像素位置到其他像素位置的欧式距离
        [~,ids]=sort(dd);
        dd=EuDist2(X(i,:),X(ids(2:k+1),:));%计算超像素块内像素值与其他像素值的欧式距离
        temp_x = X(ids(2:k+1),:);%块内最近邻像素
        temp_dd = dd;%记录像素值距离距离
        if (sum(temp_dd==0)==k-1)%k-1个近邻像素与元素本身相同时
            X_temp(i,:) = X(i,:);
        else
            temp_w = exp(-dd.^2/(2*mean(dd))^2);%欧拉核函数计算权重
            temp_w = temp_w/sum(temp_w);
            X_temp(i,:) = temp_w*temp_x;%加权平均获取新向量
        end
    end
end