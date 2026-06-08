
    function rw = rand_walk(n,t,sm)

        totalNodes = n * n;
        inx=[1:totalNodes];
        
        
        
        %% 加权
        adjMatrix = zeros(totalNodes, totalNodes);
        center = (n^2 + 1) / 2; % 中心节点的索引
        distanceValues = zeros(totalNodes, 1);
        
        for i = 1:totalNodes
            % 计算节点 i 的行和列
            row_i = floor((i - 1) / n) + 1;
            col_i = mod(i - 1, n) + 1;
            
            % 计算中心节点的行和列
            row_c = floor((center - 1) / n) + 1;
            col_c = mod(center - 1, n) + 1;
            
            % 计算欧氏距离
            distance = (row_i - row_c)^2 + (col_i - col_c)^2;
            distanceValues(i) = distance;
        end
        distanceValues=distanceValues-max(distanceValues);
        distanceValues=distanceValues/(4*sm);
       
        for i = 1:totalNodes
             weight=distanceValues(i);
             adjMatrix(i, i) = exp(weight);
            
            row_i = floor((i - 1) / n) + 1;
            col_i = mod(i - 1, n) + 1;
            

            directions = [row_i - 1, col_i;
                           row_i + 1, col_i;
                           row_i, col_i - 1;
                           row_i, col_i + 1];
            
            
            for j = 1:4
                newRow = directions(j, 1);
                newCol = directions(j, 2);
                
                
                if newRow >= 1 && newRow <= n && newCol >= 1 && newCol <= n

                    neighbor = (newRow - 1) * n + newCol;
                    
                    weight=distanceValues(neighbor);
                   
                     adjMatrix(i, neighbor) = exp(weight);

                end
            end
        end
        adjMatrixs=sum(adjMatrix');
        adjMatrix=adjMatrix./adjMatrixs';
        rw=full(sparseMatrixPower(sparse(adjMatrix),t));
        rws=sum(rw');
        rw=rw./rws';

