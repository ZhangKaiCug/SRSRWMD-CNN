function result = sparseMatrixPower(A, power)
    % 初始化结果为单位矩阵
    result = speye(size(A, 1));
    
    % 当前的幂次
    currentPower = A;
    
    % 从最低有效位开始分解
    while power > 0
        if mod(power, 2) == 1
            result = result * currentPower;
        end
        currentPower = currentPower * currentPower;
        power = floor(power / 2);
    end
end