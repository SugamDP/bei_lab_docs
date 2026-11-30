% FILE: bfs_romania.pl
% DESC: Breadth-First Search on the Romania road map
% AUTH: Er. Prajwal Thapa | Himalaya College of Engineering

:- [romania].    % load shared knowledge base

% ¦¦¦ BFS MAIN PREDICATE ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

% bfs(+Start, +Goal, -Path, -Cost, -NodesExpanded)
% Queue entry: state(City, ReversePath, CostSoFar)

bfs(Start, Goal, Path, Cost, Nodes) :-
    nb_setval(node_count, 0),
    bfs_loop([state(Start, [Start], 0)], [], Goal, RevPath, Cost),
    nb_getval(node_count, Nodes),
    reverse(RevPath, Path).

% ¦¦¦ BFS QUEUE LOOP ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

% Goal reached
bfs_loop([state(Goal, Path, Cost)|_], _, Goal, Path, Cost) :-
    nb_getval(node_count, N),
    N1 is N + 1,
    nb_setval(node_count, N1).

% Expand head node — add successors to REAR (FIFO)
bfs_loop([state(City, Path, Cost)|Rest], Visited, Goal,
         FinalPath, FinalCost) :-
    nb_getval(node_count, N),
    N1 is N + 1,
    nb_setval(node_count, N1),

    findall(
        state(Next, [Next|Path], NC),
        (
            connected(City, Next, D),
            \+ member(Next, Visited),
            \+ member(state(Next,_,_), Rest),
            NC is Cost + D
        ),
        Succs
    ),

    append(Rest, Succs, NewQueue),
    bfs_loop(NewQueue, [City|Visited], Goal, FinalPath, FinalCost).

% ¦¦¦ DISPLAY ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

print_path([]).
print_path([H]) :-
    format('~w', [H]).
print_path([H|T]) :-
    format('~w -> ', [H]),
    print_path(T).

bfs_solve(Start, Goal) :-
    format('~n=== BFS: ~w --> ~w ===~n', [Start, Goal]),
    (
        bfs(Start, Goal, Path, Cost, Nodes)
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

% ¦¦¦ BFS WITH FRONTIER SIZE TRACKING ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

bfs_stats(Start, Goal) :-
    nb_setval(node_count, 0),
    nb_setval(max_frontier, 0),
    bfs_loop_s([state(Start,[Start],0)], [], Goal, RevP, Cost),
    nb_getval(node_count, Nodes),
    nb_getval(max_frontier, MaxF),
    reverse(RevP, Path),
    length(Path, L),
    Depth is L - 1,
    format('~n=== BFS Statistics: ~w --> ~w ===~n', [Start, Goal]),
    format('Path : '),
    print_path(Path), nl,
    format('Cost : ~w km~n', [Cost]),
    format('Depth : ~w~n', [Depth]),
    format('Nodes expanded: ~w~n', [Nodes]),
    format('Max frontier : ~w nodes~n', [MaxF]).

bfs_loop_s([state(Goal,Path,Cost)|_], _, Goal, Path, Cost) :-
    nb_getval(node_count, N),
    N1 is N + 1,
    nb_setval(node_count, N1).

bfs_loop_s([state(City,Path,Cost)|Rest], Visited, Goal, FP, FC) :-
    nb_getval(node_count, N),
    N1 is N + 1,
    nb_setval(node_count, N1),

    findall(
        state(Nx,[Nx|Path],NC),
        (
            connected(City, Nx, D),
            \+ member(Nx, Visited),
            \+ member(state(Nx,_,_), Rest),
            NC is Cost + D
        ),
        Succs
    ),

    append(Rest, Succs, NewQ),
    length(NewQ, FL),
    nb_getval(max_frontier, MF0),
    (FL > MF0 -> nb_setval(max_frontier, FL) ; true),

    bfs_loop_s(NewQ, [City|Visited], Goal, FP, FC).

% Print nodes level by level
bfs_level_order(Start, Goal) :-
    bfs_level_queue([state(Start,0)], [], Goal).

bfs_level_queue([], _, _) :- !.

bfs_level_queue([state(Goal,L)|_], _, Goal) :-
    format('Level ~w : ~w~n', [L, Goal]).

bfs_level_queue([state(City,L)|Rest], Visited, Goal) :-
    format('Level ~w : ~w~n', [L, City]),

    findall(
        state(Next,L1),
        (
            connected(City, Next, _),
            \+ member(Next,Visited),
            \+ member(state(Next,_),Rest),
            L1 is L+1
        ),
        Succs
    ),

    append(Rest, Succs, NewQueue),
    bfs_level_queue(NewQueue,[City|Visited],Goal).
