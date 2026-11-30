% FILE: dfs_romania.pl
% DESC: Depth-First Search on the Romania road map
% AUTH: Er. Prajwal Thapa | Himalaya College of Engineering

:- [romania].

% ¦¦¦ DFS MAIN PREDICATE ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

% dfs(+Start, +Goal, -Path, -Cost, -NodesExpanded)

dfs(Start, Goal, Path, Cost, Nodes) :-
    nb_setval(node_count, 0),
    dfs_rec(Start, Goal, [Start], RevPath, 0, Cost),
    nb_getval(node_count, Nodes),
    reverse(RevPath, Path).

% ¦¦¦ DFS RECURSIVE CORE ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

% Base case: reached the goal
dfs_rec(Goal, Goal, Visited, Visited, Cost, Cost) :-
    nb_getval(node_count, N),
    N1 is N + 1,
    nb_setval(node_count, N1).

% Recursive: move to an unvisited neighbour
dfs_rec(City, Goal, Visited, Path, CostIn, CostOut) :-
    nb_getval(node_count, N),
    N1 is N + 1,
    nb_setval(node_count, N1),

    connected(City, Next, D),
    \+ member(Next, Visited),

    NextCost is CostIn + D,
    dfs_rec(Next, Goal, [Next|Visited], Path, NextCost, CostOut).

% ¦¦¦ DFS TRACE (shows every visit and backtrack) ¦¦¦¦¦¦¦

dfs_trace(Start, Goal) :-
    nb_setval(node_count, 0),
    format('~nDFS Trace: ~w --> ~w~n', [Start, Goal]),
    dfs_rec_trace(Start, Goal, [Start], RevPath, 0, Cost),
    nb_getval(node_count, Nodes),
    reverse(RevPath, Path),
    format('~nSOLUTION: '),
    print_path(Path), nl,
    format('Cost: ~w km | Nodes expanded: ~w~n', [Cost, Nodes]).

dfs_rec_trace(Goal, Goal, Vis, Vis, Cost, Cost) :-
    nb_getval(node_count, N),
    N1 is N + 1,
    nb_setval(node_count, N1),
    format(' [GOAL] ~w (cost ~w km)~n', [Goal, Cost]).

dfs_rec_trace(City, Goal, Vis, Path, CostIn, CostOut) :-
    nb_getval(node_count, N),
    N1 is N + 1,
    nb_setval(node_count, N1),

    format(' [VISIT] ~w (cost ~w km)~n', [City, CostIn]),

    connected(City, Next, D),
    \+ member(Next, Vis),

    NextCost is CostIn + D,
    dfs_rec_trace(Next, Goal, [Next|Vis], Path, NextCost, CostOut).

% ¦¦¦ DISPLAY & UTILITIES ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

print_path([]).
print_path([H]) :-
    format('~w', [H]).
print_path([H|T]) :-
    format('~w -> ', [H]),
    print_path(T).

dfs_solve(Start, Goal) :-
    format('~n=== DFS: ~w --> ~w ===~n', [Start, Goal]),
    (
        dfs(Start, Goal, Path, Cost, Nodes)
    ->
        length(Path, L),
        Depth is L - 1,
        format('Path : '),
        print_path(Path), nl,
        format('Cost : ~w km~n', [Cost]),
        format('Depth : ~w~n', [Depth]),
        format('Nodes : ~w expanded~n', [Nodes])
    ;
        format('No solution found.~n')
    ).

% Find all DFS solutions via backtracking (first 5)

dfs_all(Start, Goal) :-
    format('~nAll DFS solutions ~w --> ~w (first 5):~n', [Start, Goal]),
    nb_setval(sc, 0),
    (
        dfs(Start, Goal, Path, Cost, _),
        nb_getval(sc, SC),
        SC < 5,
        SC1 is SC + 1,
        nb_setval(sc, SC1),
        format(' [~w] ~w km: ', [SC1, Cost]),
        print_path(Path), nl,
        fail
    ;
        nb_getval(sc, T),
        format('Total shown: ~w~n', [T])
    ).
