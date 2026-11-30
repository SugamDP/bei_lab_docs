% FILE: search_compare_all.pl
% DESC: Compare BFS, DFS, IDS, GBFS and A*


:- [romania].
:- [bfs_romania].
:- [dfs_romania].
:- [ids_romania].
:- [gbfs_romania].
:- [astar_romania].



% =====================================================
% FULL SEARCH COMPARISON
% =====================================================


compare_informed(Start,Goal,DLSLimit) :-

    format('~n'),
    format(
    '=== FULL SEARCH COMPARISON: ~w --> ~w ===~n~n',
    [Start,Goal]
    ),


    % BFS

    (
        bfs(Start,Goal,PB,CB,NB)
    ->
        length(PB,LB),
        DB is LB-1
    ;
        PB=none,
        CB=0,
        NB=0,
        DB=0
    ),



    % DFS

    (
        dfs(Start,Goal,PD,CD,ND)
    ->
        length(PD,LD),
        DD is LD-1
    ;
        PD=none,
        CD=0,
        ND=0,
        DD=0
    ),



    % IDS

    (
        ids(Start,Goal,PI,CI,NI,_)
    ->
        length(PI,LI),
        DI is LI-1
    ;
        PI=none,
        CI=0,
        NI=0,
        DI=0
    ),



    % GBFS

    (
        gbfs(Start,Goal,PG,CG,NG)
    ->
        length(PG,LG),
        DG is LG-1
    ;
        PG=none,
        CG=0,
        NG=0,
        DG=0
    ),



    % A*

    (
        astar(Start,Goal,PA,CA,NA)
    ->
        length(PA,LA),
        DA is LA-1
    ;
        PA=none,
        CA=0,
        NA=0,
        DA=0
    ),



    format(
    'Method | Depth | Cost(km) | Nodes | Optimal? | Uses h?~n'
    ),

    format(
    '---------|-------|----------|-------|----------|--------~n'
    ),



    format(
    'BFS | ~w | ~w | ~w | Yes* | No~n',
    [DB,CB,NB]
    ),


    format(
    'DFS | ~w | ~w | ~w | No | No~n',
    [DD,CD,ND]
    ),


    format(
    'IDS | ~w | ~w | ~w | Yes* | No~n',
    [DI,CI,NI]
    ),


    format(
    'GBFS | ~w | ~w | ~w | No | Yes~n',
    [DG,CG,NG]
    ),


    format(
    'A* | ~w | ~w | ~w | Yes | Yes~n',
    [DA,CA,NA]
    ),



    nl,


    format('BFS Path: '),
    print_path(PB),
    nl,


    format('DFS Path: '),
    print_path(PD),
    nl,


    format('IDS Path: '),
    print_path(PI),
    nl,


    format('GBFS Path: '),
    print_path(PG),
    nl,


    format('A* Path: '),
    print_path(PA),
    nl.
