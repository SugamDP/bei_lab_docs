% FILE: search_compare.pl
% DESC: Compare BFS, DFS, DLS, IDS on the same query

:- [romania].
:- [bfs_romania].
:- [dfs_romania].
:- [dls_romania].
:- [ids_romania].


% ¦¦¦ SEARCH COMPARISON ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

compare_all(Start, Goal, DLSLimit) :-

    format('~n'),
    format('=== SEARCH COMPARISON: ~w --> ~w ===~n~n',
           [Start, Goal]),

    % BFS
    (
        bfs(Start, Goal, PathBFS, CostBFS, NBFS)
    ->
        length(PathBFS, LB),
        DB is LB - 1
    ;
        PathBFS = none,
        CostBFS = 0,
        NBFS = 0,
        DB = 0
    ),


    % DFS
    (
        dfs(Start, Goal, PathDFS, CostDFS, NDFS)
    ->
        length(PathDFS, LD),
        DD is LD - 1
    ;
        PathDFS = none,
        CostDFS = 0,
        NDFS = 0,
        DD = 0
    ),


    % DLS
    dls(Start, Goal, DLSLimit, ResDLS, NDLS),

    (
        ResDLS = solution(PathDLS, CostDLS)
    ->
        length(PathDLS, LL),
        DL is LL - 1
    ;
        PathDLS = none,
        CostDLS = 0,
        DL = 0
    ),


    % IDS
    (
        ids(Start, Goal, PathIDS, CostIDS, NIDS, _)
    ->
        length(PathIDS, LI),
        DI is LI - 1
    ;
        PathIDS = none,
        CostIDS = 0,
        NIDS = 0,
        DI = 0
    ),


    format('Method | Depth | Cost (km) | Nodes | Optimal?~n'),
    format('----------|-------|-----------|-------|--------~n'),

    format('BFS | ~w | ~w | ~w | Yes (uniform)~n',
           [DB, CostBFS, NBFS]),

    format('DFS | ~w | ~w | ~w | No~n',
           [DD, CostDFS, NDFS]),

    format('DLS (~w) | ~w | ~w | ~w | No~n',
           [DLSLimit, DL, CostDLS, NDLS]),

    format('IDS | ~w | ~w | ~w | Yes (uniform)~n',
           [DI, CostIDS, NIDS]),


    nl,

    format('BFS Path : '),
    print_path(PathBFS),
    nl,

    format('DFS Path : '),
    print_path(PathDFS),
    nl,

    format('IDS Path : '),
    print_path(PathIDS),
    nl.



% ¦¦¦ THEORETICAL COMPLEXITY ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

complexity_report(B, D, L) :-

    BFSt is round(B**D),
    BFSs is round(B**D),

    DFSt is round(B**(D+2)),
    DFSs is B*(D+2),

    DLSt is round(B**L),
    DLSs is B*L,

    IDSt is round(B**D),
    IDSs is B*D,


    format(
    '~n=== Theoretical Complexity (b=~w, d=~w, l=~w) ===~n',
    [B,D,L]),

    format('Method | Time O(.) | Space O(.)~n'),
    format('-------|---------------|----------~n'),

    format('BFS | b^d = ~w | b^d = ~w~n',
           [BFSt, BFSs]),

    format('DFS | b^m approx ~w | bm = ~w~n',
           [DFSt, DFSs]),

    format('DLS | b^l = ~w | bl = ~w~n',
           [DLSt, DLSs]),

    format('IDS | b^d = ~w | bd = ~w~n',
           [IDSt, IDSs]).



% ¦¦¦ EMPIRICAL TIMING ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

benchmark(Start, Goal) :-

    format('~n=== Timing (~w -> ~w) ===~n',
           [Start, Goal]),


    get_time(T0),
    bfs(Start, Goal, _, _, _),
    get_time(T1),


    get_time(T2),
    dfs(Start, Goal, _, _, _),
    get_time(T3),


    get_time(T4),
    ids(Start, Goal, _, _, _, _),
    get_time(T5),


    format('BFS : ~4f ms~n',
           [(T1-T0)*1000]),

    format('DFS : ~4f ms~n',
           [(T3-T2)*1000]),

    format('IDS : ~4f ms~n',
           [(T5-T4)*1000]).
