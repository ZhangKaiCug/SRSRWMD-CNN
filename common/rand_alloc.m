function mapping = rand_alloc(n, m, probMatrix)
    rng(0);
    allocated = zeros(1, m);
    mapping = zeros(n, 1);
    probMatrix(isnan(probMatrix)) = 0;
    probMatrix(isinf(probMatrix)) = 0;  
    % 按最大概率降序处理A元素（保留原策略）
    maxProb = max(probMatrix, [], 2);
    [~, sortedIndices] = sort(maxProb, 'descend');
    
    for i = 1:n
        aIndex = sortedIndices(i);
        
        % 真正的轮盘赌：按概率权重选择
        probs = probMatrix(aIndex, :);
        
        % 排除已分配的B元素（概率置0）
        probs(allocated == 1) = 0;
        
        if sum(probs) == 0
            % 无可用候选，随机选未分配的
            available = find(allocated == 0);
            if isempty(available)
                mapping(aIndex) = NaN;
            else
                bIndex = available(randi(length(available)));
                mapping(aIndex) = bIndex;
                allocated(bIndex) = 1;
            end
       else
    % 轮盘赌选择
    probs = probs / sum(probs);
    cumProbs = cumsum(probs);
    r = rand();
    bIndex = find(cumProbs >= r, 1, 'first');
    
    % 兜底：浮点误差导致没找到时，选最后一个概率非0的
    if isempty(bIndex)
        bIndex = find(probs > 0, 1, 'last');
    end
    
    mapping(aIndex) = bIndex;
    allocated(bIndex) = 1;
end
    end
end

% 显示映射结果
