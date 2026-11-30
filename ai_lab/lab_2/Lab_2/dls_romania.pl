% FILE: dls_romania.pl
% DESC: Depth-Limited Search on the Romania road map
% AUTH: Er. Prajwal Thapa | Himalaya College of Engineering

:- [romania].

% ¦¦¦ DLS TOP-LEVEL ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

% dls(+Start, +Goal, +Limit, -Result, -NodesExpanded)
% Result = solution(Path,Cost) | cutoff | failure

dls(Start, Goal, Limit, Result, Nodes) :-
    nb_setval(node_count, 0),
    nb_setval(cutoff_flag, false),

    dls_rec(Start, Goal, [Start], 0, 0, Limit, PR, _),

    nb_getval(node_count, Nodes),
    nb_getval(cutoff_flag, CF),

    (
        PR = found(RevPath, Cost)
    ->
        reverse(RevPath, Path),
        Result = solution(Path, Cost)

    ;
        CF = true
    ->
        Result = cutoff

    ;
        Result = failure
    ).


% ¦¦¦ DLS RECURSIVE CORE ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

% Goal reached
dls_rec(Goal, Goal, Visited, _, Cost, _, found(Visited, Cost), Cost) :-
    nb_getval(node_count, N),
    N1 is N + 1,
    nb_setval(node_count, N1).


% Depth limit reached
dls_rec(City, Goal, _Visited, Depth, _CostIn, Limit, no_result, _) :-
    City \= Goal,
    Depth >= Limit,
    !,

    nb_getval(node_count, N),
    N1 is N + 1,
    nb_setval(node_count, N1),

    nb_setval(cutoff_flag, true).


% Expand node
dls_rec(City, Goal, Visited, Depth, CostIn, Limit, Result, CostOut) :-
    nb_getval(node_count, N),
    N1 is N + 1,
    nb_setval(node_count, N1),

    connected(City, Next, Distance),
    \+ member(Next, Visited),

    NewDepth is Depth + 1,
    NewCost is CostIn + Distance,

    dls_rec(
        Next,
        Goal,
        [Next|Visited],
        NewDepth,
        NewCost,
        Limit,
        Result,
        CostOut
    ).


% ¦¦¦ DISPLAY ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

print_path([]).

print_path([H]) :-
    format('~w', [H]).

print_path([H|T]) :-
    format('~w -> ', [H]),
    print_path(T).


dls_solve(Start, Goal, Limit) :-

    format('~n=== DLS: ~w --> ~w (limit=~w) ===~n',
           [Start, Goal, Limit]),

    dls(Start, Goal, Limit, Result, Nodes),

    (
        Result = solution(Path, Cost)
    ->
        length(Path, L),
        Depth is L - 1,

        format('Result : SOLUTION~n'),
        format('Path : '),
        print_path(Path),
        nl,

        format('Cost : ~w km~n', [Cost]),
        format('Depth : ~w~n', [Depth]),
        format('Nodes : ~w~n', [Nodes])


    ;
        Result = cutoff
    ->
        format('Result : CUTOFF (goal may lie beyond depth ~w)~n',
               [Limit]),

        format('Nodes : ~w~n', [Nodes])


    ;
        format('Result : FAILURE (no solution exists)~n'),
        format('Nodes : ~w~n', [Nodes])
    ).



% ¦¦¦ DLS SWEEP: limits 0 .. MaxLimit ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

dls_sweep(Start, Goal, MaxLimit) :-

    format('~nDLS Sweep: ~w --> ~w (limits 0..~w)~n',
           [Start, Goal, MaxLimit]),

    forall(
        between(0, MaxLimit, Limit),

        (
            dls(Start, Goal, Limit, Result, Nodes),

            (
                Result = solution(Path, Cost)
            ->
                length(Path, L),
                Depth is L - 1,

                format(
                ' limit=~w : SOLUTION depth=~w cost=~w km nodes=~w~n',
                [Limit, Depth, Cost, Nodes]
                )

            ;

                format(
                ' limit=~w : ~w nodes=~w~n',
                [Limit, Result, Nodes]
                )
            )
        )
    ).
