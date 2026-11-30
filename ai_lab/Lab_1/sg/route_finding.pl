% road(From, To, Distance_km)

road(ratnapark, thamel, 2).
road(thamel, boudha, 7).
road(thamel, swayambhu, 3).
road(ratnapark, patan, 4).
road(patan, bhaktapur, 14).
road(boudha, bhaktapur, 8).
road(swayambhu, kirtipur, 4).
road(kirtipur, patan, 6).
road(bhaktapur, nagarkot, 20).

% Additional locations
road(ratnapark, pashupatinath, 5).
road(pashupatinath, chabahil, 2).
road(chabahil, boudha, 3).
road(thamel, balaju, 6).
road(patan, godavari, 15).
road(bhaktapur, dhulikhel, 30).

% Make roads bidirectional
connected(X, Y, D) :- road(X, Y, D).
connected(X, Y, D) :- road(Y, X, D).

% Goal test
goal(bhaktapur).

% path(Start, Goal, Visited, Path, TotalDist)

path(Goal, Goal, _, [Goal], 0).

path(Start, Goal, Visited, [Start|Rest], TotalDist) :-
    connected(Start, Next, D),
    \+ member(Next, Visited),
    path(Next, Goal, [Next|Visited], Rest, Dist),
    TotalDist is D + Dist.

% Find a route
find_route(Start, Goal) :-
    path(Start, Goal, [Start], Path, Dist),
    format('Route: ~w~n', [Path]),
    format('Total Distance: ~w km~n', [Dist]).

% Find shortest route
shortest_route(Start, Goal) :-
    findall(D-P,
        path(Start, Goal, [Start], P, D),
        Pairs),
    Pairs \= [],
    msort(Pairs, [MinD-MinP|_]),
    format('Shortest Route: ~w~n', [MinP]),
    format('Distance: ~w km~n', [MinD]).

% List all routes
all_routes(Start, Goal) :-
    findall(D-P,
        path(Start, Goal, [Start], P, D),
        Pairs),
    length(Pairs, N),
    format('Found ~w route(s):~n', [N]),
    forall(member(D-P, Pairs),
        format('~w (~w km)~n', [P, D])).

% reachable(Start, Goal)

reachable(Start, Goal) :-
    reachable(Start, Goal, [Start]).

reachable(Goal, Goal, _).

reachable(Start, Goal, Visited) :-
    connected(Start, Next, _),
    \+ member(Next, Visited),
    reachable(Next, Goal, [Next|Visited]).
