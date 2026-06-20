function bodies = mind_switcher_machine(N)

    if N < 2
        error('N must be at least 2');
    end

    %==================================================
    % Random derangement
    %==================================================

    while true
        bodies = randperm(N);

        if all(bodies ~= 1:N)
            break;
        end
    end

    fprintf('\n=== INITIAL CONFIGURATION ===\n');

    fprintf('Body : ');
    fprintf('%3d ',1:N);
    fprintf('\n');

    fprintf('Mind : ');
    fprintf('%3d ',bodies);
    fprintf('\n\n');


    %==================================================
    % Add helpers X and Y
    %==================================================

    X = N + 1;
    Y = N + 2;

    bodies(X) = X;
    bodies(Y) = Y;


    %==================================================
    % Find cycles of π
    %==================================================

    visited = false(1,N);
    cycles = {};

    for i = 1:N

        if visited(i)
            continue;
        end

        cycle = [];
        current = i;

        while ~visited(current)

            visited(current) = true;
            cycle(end+1) = current;

            current = bodies(current);

        end

        if length(cycle) > 1
            cycles{end+1} = cycle;
        end

    end


    fprintf('Cycles found: %d\n\n', length(cycles));


    %==================================================
    % Apply σ cycle by cycle
    %==================================================

    for c = 1:length(cycles)

        cyc = cycles{c};
        k = length(cyc);

        c1 = cyc(1);

        % (x c1)
        bodies = swap_minds(bodies, X, c1);

        % (y c2)(y c3)...(y ck)
        for j = 2:k
            bodies = swap_minds(bodies, Y, cyc(j));
        end

        % (x c2)
        bodies = swap_minds(bodies, X, cyc(2));

        % (y c1)
        bodies = swap_minds(bodies, Y, c1);

    end


    %==================================================
    % Final (xy) if needed
    %==================================================

    if bodies(X) == Y && bodies(Y) == X
        bodies = swap_minds(bodies, X, Y);
    end


    %==================================================
    % Output
    %==================================================

    fprintf('=== FINAL CONFIGURATION ===\n');

    fprintf('Body : ');
    fprintf('%3d ',1:(N+2));
    fprintf('\n');

    fprintf('Mind : ');
    fprintf('%3d ',bodies);
    fprintf('\n\n');

    if all(bodies(1:N) == 1:N)

        fprintf('SUCCESS\n');

    else

        fprintf('FAILURE\n');

        fprintf('Wrong bodies:\n');
        disp(find(bodies(1:N) ~= 1:N));

    end

end


%======================================================
% Swap minds between two bodies
%======================================================

function v = swap_minds(v,a,b)

    tmp = v(a);
    v(a) = v(b);
    v(b) = tmp;

end
