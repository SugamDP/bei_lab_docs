% FILE: astar_romania.pl
% DESC: A* Search on Romania road map

:- [romania].


% =====================================================
% PRIORITY QUEUE (ordered by F = G + H)
% =====================================================

pq_insert_f(State, [], [State]).

pq_insert_f(
    state(C,P,G,H,F),
    [state(C1,P1,G1,H1,F1)|T],
    [state(C,P,G,H,F),state(C1,P1,G1,H1,F1)|T]
) :-
    F =< F1,
    !.

pq_insert_f(S,[H1|T],[H1|T1]) :-
    pq_insert_f(S,T,T1).


insert_all([],Q,Q).

insert_all([S|Ss],Q0,QF) :-
    pq_insert_f(S,Q0,Q1),
    insert_all(Ss,Q1,QF).



% =====================================================
% A* MAIN
% =====================================================

astar(Start,Goal,Path,Cost,Nodes) :-

    nb_setval(node_count,0),

    sld(Start,H0),

    F0 is H0,

    astar_loop(
        [state(Start,[Start],0,H0,F0)],
        [],
        Goal,
        RevPath,
        Cost
    ),

    reverse(RevPath,Path),

    nb_getval(node_count,Nodes).



% =====================================================
% GOAL
% =====================================================

astar_loop(
    [state(Goal,Path,Cost,_,_)|_],
    _,
    Goal,
    Path,
    Cost
) :-

    nb_getval(node_count,N),
    N1 is N+1,
    nb_setval(node_count,N1).



% =====================================================
% EXPAND NODE
% =====================================================

astar_loop(
    [state(City,Path,G,_,_)|Rest],
    Visited,
    Goal,
    FinalPath,
    FinalCost
) :-

    nb_getval(node_count,N),
    N1 is N+1,
    nb_setval(node_count,N1),


    findall(
        state(Next,[Next|Path],NG,H,F),

        (
            connected(City,Next,D),

            \+ member(Next,Visited),

            NG is G+D,

            sld(Next,H),

            F is NG+H
        ),

        Succs
    ),


    insert_all(Succs,Rest,NewQueue),


    astar_loop(
        NewQueue,
        [City|Visited],
        Goal,
        FinalPath,
        FinalCost
    ).



astar_loop([],_,_,_,_) :-
    fail.



% =====================================================
% DISPLAY
% =====================================================

print_path([H]) :-
    write(H).

print_path([H|T]) :-
    write(H),
    write(' -> '),
    print_path(T).



% =====================================================
% SOLVE
% =====================================================

astar_solve(Start,Goal) :-

    format(
    '~n=== A*: ~w --> ~w ===~n',
    [Start,Goal]
    ),

    (
        astar(Start,Goal,Path,Cost,Nodes)

    ->

        length(Path,L),
        Depth is L-1,

        write('Path : '),
        print_path(Path),
        nl,

        format('Cost : ~w km~n',[Cost]),

        format('Depth : ~w~n',[Depth]),

        format('Nodes : ~w expanded~n',[Nodes])

    ;

        write('No solution found.'),nl
    ).



% =====================================================
% A* TRACE
% =====================================================

astar_trace(Start,Goal) :-

    nb_setval(trace_nodes,0),

    format(
    '~nA* Trace: ~w --> ~w~n',
    [Start,Goal]
    ),

    sld(Start,H0),

    F0 is H0,

    trace_loop(
        [state(Start,[Start],0,H0,F0)],
        [],
        Goal
    ).



trace_loop(
    [state(Goal,Path,G,H,F)|_],
    _,
    Goal
) :-

    format(
    '[GOAL] ~w g=~w h=~w f=~w~n',
    [Goal,G,H,F]
    ),

    reverse(Path,Sol),

    nb_getval(trace_nodes,N),

    write('SOLUTION: '),
    print_path(Sol),
    nl,

    format(
    'Cost: ~w km | Nodes expanded: ~w~n',
    [G,N]
    ).



trace_loop(
    [state(City,Path,G,H,F)|Rest],
    Visited,
    Goal
) :-

    nb_getval(trace_nodes,N),
    N1 is N+1,
    nb_setval(trace_nodes,N1),


    format(
    '[EXP] ~w g=~w h=~w f=~w~n',
    [City,G,H,F]
    ),


    findall(
        state(Nx,[Nx|Path],NG,HN,FN),

        (
            connected(City,Nx,D),

            \+ member(Nx,Visited),

            NG is G+D,

            sld(Nx,HN),

            FN is NG+HN
        ),

        Succ
    ),


    insert_all(Succ,Rest,NewQ),


    trace_loop(
        NewQ,
        [City|Visited],
        Goal
    ).



% =====================================================
% STATISTICS
% =====================================================

astar_stats(Start,Goal) :-

    astar(Start,Goal,Path,Cost,Nodes),

    length(Path,L),

    Depth is L-1,


    nl,

    write('========== A* Statistics =========='),nl,

    format('Start City : ~w~n',[Start]),

    format('Goal City : ~w~n',[Goal]),

    format('Path : '),
    print_path(Path),
    nl,

    format('Depth : ~w~n',[Depth]),

    format('Cost : ~w km~n',[Cost]),

    format('Nodes Expanded : ~w~n',[Nodes]),

    write('==================================='),nl.
