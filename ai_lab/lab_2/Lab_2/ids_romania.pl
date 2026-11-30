% FILE: ids_romania.pl
% DESC: Iterative Deepening Search on the Romania road map
% AUTH: Er. Prajwal Thapa | Himalaya College of Engineering

:- [romania].

% ¦¦¦ IDS TOP-LEVEL ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

% ids(+Start, +Goal, -Path, -Cost, -TotalNodes, -FinalLimit)

ids(Start, Goal, Path, Cost, TotalNodes, FinalLimit) :-
    nb_setval(total_nodes, 0),
    ids_iter(Start, Goal, 0, Path, Cost, FinalLimit),
    nb_getval(total_nodes, TotalNodes).


ids_iter(Start, Goal, Limit, Path, Cost, FinalLimit) :-
    nb_setval(node_count, 0),
    nb_setval(cutoff_flag, false),

    ids_dls(Start, Goal, [Start], 0, 0, Limit, PR, _),

    nb_getval(node_count, N),
    nb_getval(total_nodes, TN),
    TN1 is TN + N,
    nb_setval(total_nodes, TN1),

    format(' [IDS] limit=~w nodes_this_iter=~w~n', [Limit, N]),

    nb_getval(cutoff_flag, CF),

    (
        PR = found(RevPath, C)
    ->
        reverse(RevPath, Path),
        Cost = C,
        FinalLimit = Limit

    ;
        CF = true
    ->
        NextLimit is Limit + 1,
        ids_iter(Start, Goal, NextLimit, Path, Cost, FinalLimit)

    ;
        fail
    ).


% ¦¦¦ IDS-DLS CORE ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

% Goal reached

ids_dls(Goal, Goal, Vis, _, Cost, _, found(Vis, Cost), Cost) :-
    nb_getval(node_count, N),
    N1 is N + 1,
    nb_setval(node_count, N1).


% Depth limit reached

ids_dls(City, Goal, _Vis, Depth, _CI, Limit, no_result, _) :-
    City \= Goal,
    Depth >= Limit,
    !,

    nb_getval(node_count, N),
    N1 is N + 1,
    nb_setval(node_count, N1),

    nb_setval(cutoff_flag, true).


% Expand node

ids_dls(City, Goal, Vis, Depth, CI, Limit, PR, CR) :-
    nb_getval(node_count, N),
    N1 is N + 1,
    nb_setval(node_count, N1),

    connected(City, Next, D),
    \+ member(Next, Vis),

    NewDepth is Depth + 1,
    NewCost is CI + D,

    ids_dls(
        Next,
        Goal,
        [Next|Vis],
        NewDepth,
        NewCost,
        Limit,
        PR,
        CR
    ).


% ¦¦¦ DISPLAY ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

print_path([]).

print_path([H]) :-
    format('~w', [H]).

print_path([H|T]) :-
    format('~w -> ', [H]),
    print_path(T).


ids_solve(Start, Goal) :-

    format('~n=== IDS: ~w --> ~w ===~n', [Start, Goal]),
    format('Iteration log:~n'),

    (
        ids(Start, Goal, Path, Cost, TotalN, Iters)

    ->
        length(Path, L),
        Depth is L - 1,

        format('~nPath : '),
        print_path(Path),
        nl,

        format('Cost : ~w km~n', [Cost]),
        format('Depth : ~w~n', [Depth]),
        format('Iterations : limits 0..~w~n', [Iters]),
        format('Total nodes: ~w expanded~n', [TotalN])

    ;
        format('No solution exists.~n')
    ).
