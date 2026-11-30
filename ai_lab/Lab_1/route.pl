% ¦¦¦ State Space: Road connections ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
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

% Make roads bidirectional
connected(X, Y, D) :- road(X, Y, D).
connected(X, Y, D) :- road(Y, X, D).

% ¦¦¦ Goal Test ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
goal(bhaktapur). % Change to any destination

% ¦¦¦ Simple Path Search (DFS with visited tracking) ¦¦¦¦¦¦¦¦
% path(Start, Goal, Visited, Path, TotalDist)

path(Goal, Goal, _, [Goal], 0).
path(Start, Goal, Visited, [Start|Rest], TotalDist) :-
connected(Start, Next, D),
\+ member(Next, Visited),
path(Next, Goal, [Next|Visited], Rest, Dist),
TotalDist is D + Dist.

% ¦¦¦ Find a route ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
find_route(Start, Goal) :-
path(Start, Goal, [Start], Path, Dist),
format('Route: ~w~n', [Path]),
format('Total Distance: ~w km~n', [Dist]).

% ¦¦¦ Find shortest route (brute force over all paths) ¦¦¦¦¦
shortest_route(Start, Goal) :-
findall(D-P,
path(Start, Goal, [Start], P, D),
Pairs),
Pairs \= [],
msort(Pairs, [MinD-MinP|_]),
format('Shortest Route: ~w~n', [MinP]),
format('Distance: ~w km~n', [MinD]).

% ¦¦¦ List all routes ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
all_routes(Start, Goal) :-
findall(D-P,
path(Start, Goal, [Start], P, D),
Pairs),
length(Pairs, N),
format('Found ~w route(s):\n', [N]),
forall(member(D-P, Pairs),
format(' ~w (~w km)~n', [P, D])).
