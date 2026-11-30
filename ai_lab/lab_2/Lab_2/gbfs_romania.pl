% FILE: gbfs_romania.pl
% DESC: Greedy Best-First Search on the Romania road map
% AUTH: Er. Prajwal Thapa | Himalaya College of Engineering

:- [romania].


% ¦¦¦ PRIORITY QUEUE HELPERS ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

% Insert state into queue ordered by h(n)

pq_insert(State, [], [State]).

pq_insert(
    state(C,P,G,H),
    [state(C1,P1,G1,H1)|T],
    [state(C,P,G,H),state(C1,P1,G1,H1)|T]
) :-
    H =< H1,
    !.

pq_insert(S, [H1|T], [H1|T1]) :-
    pq_insert(S,T,T1).



% ¦¦¦ GBFS MAIN PREDICATE ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

% gbfs(+Start,+Goal,-Path,-Cost,-Nodes)

gbfs(Start, Goal, Path, Cost, Nodes) :-

    nb_setval(node_count,0),

    sld(Start,H0),

    gbfs_loop(
        [state(Start,[Start],0,H0)],
        [],
        Goal,
        RevPath,
        Cost
    ),

    nb_getval(node_count,Nodes),

    reverse(RevPath,Path).



% ¦¦¦ GBFS LOOP ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦


% Goal reached

gbfs_loop(
    [state(Goal,Path,Cost,_)|_],
    _,
    Goal,
    Path,
    Cost
) :-

    nb_getval(node_count,N),
    N1 is N+1,
    nb_setval(node_count,N1).



% Expand node

gbfs_loop(
    [state(City,Path,Cost,_)|Rest],
    Visited,
    Goal,
    FinalPath,
    FinalCost
) :-

    nb_getval(node_count,N),
    N1 is N+1,
    nb_setval(node_count,N1),


    findall(
        state(Next,[Next|Path],NC,H),

        (
            connected(City,Next,D),

            \+ member(Next,Visited),

            \+ member(state(Next,_,_,_),Rest),

            NC is Cost+D,

            sld(Next,H)
        ),

        Succs
    ),


    foldl(pq_insert,Succs,Rest,NewQueue),

    gbfs_loop(
        NewQueue,
        [City|Visited],
        Goal,
        FinalPath,
        FinalCost
    ).





% ¦¦¦ DISPLAY ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦


print_path([H]) :-
    format('~w',[H]).

print_path([H|T]) :-
    format('~w -> ',[H]),
    print_path(T).



gbfs_solve(Start,Goal) :-

    format(
    '~n=== GBFS: ~w --> ~w ===~n',
    [Start,Goal]
    ),


    (
        gbfs(Start,Goal,Path,Cost,Nodes)

    ->

        length(Path,L),
        Depth is L-1,

        format('Path : '),
        print_path(Path),
        nl,

        format('Cost : ~w km~n',[Cost]),

        format('Depth : ~w~n',[Depth]),

        format('Nodes : ~w expanded~n',[Nodes])


    ;

        format('No solution found.~n')
    ).




% ¦¦¦ GBFS TRACE ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦


gbfs_trace(Start,Goal) :-

    nb_setval(node_count,0),

    format(
    '~nGBFS Trace: ~w --> ~w~n',
    [Start,Goal]
    ),


    sld(Start,H0),


    gbfs_rec_trace(
        [state(Start,[Start],0,H0)],
        [],
        Goal,
        RevPath,
        Cost
    ),


    nb_getval(node_count,Nodes),

    reverse(RevPath,Path),


    format('~nSOLUTION: '),
    print_path(Path),
    nl,


    format(
    'Cost: ~w km | Nodes expanded: ~w~n',
    [Cost,Nodes]
    ).




gbfs_rec_trace(
    [state(Goal,Path,Cost,H)|_],
    _,
    Goal,
    Path,
    Cost
) :-

    nb_getval(node_count,N),
    N1 is N+1,
    nb_setval(node_count,N1),

    format(
    ' [GOAL] ~w h=~w cost=~w km~n',
    [Goal,H,Cost]
    ).



gbfs_rec_trace(
    [state(City,Path,Cost,H)|Rest],
    Visited,
    Goal,
    FP,
    FC
) :-

    nb_getval(node_count,N),
    N1 is N+1,
    nb_setval(node_count,N1),


    format(
    ' [EXPAND] ~w h=~w g=~w~n',
    [City,H,Cost]
    ),


    findall(
        state(Next,[Next|Path],NC,HN),

        (
            connected(City,Next,D),

            \+ member(Next,Visited),

            \+ member(state(Next,_,_,_),Rest),

            NC is Cost+D,

            sld(Next,HN)
        ),

        Succs
    ),


    foldl(pq_insert,Succs,Rest,NewQ),


    gbfs_rec_trace(
        NewQ,
        [City|Visited],
        Goal,
        FP,
        FC
    ).
