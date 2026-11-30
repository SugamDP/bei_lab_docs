% FILE: romania.pl
% DESC: Romania road map — shared knowledge base (AIMA Fig 3.1)
% Distances are in kilometres.

% road(City1, City2, Distance_km)

road(arad, zerind, 75).
road(arad, sibiu, 140).
road(arad, timisoara, 118).
road(zerind, oradea, 71).
road(oradea, sibiu, 151).
road(sibiu, fagaras, 99).
road(sibiu, rimnicu_vilcea, 80).
road(timisoara, lugoj, 111).
road(lugoj, mehadia, 70).
road(mehadia, dobreta, 75).
road(dobreta, craiova, 120).
road(craiova, rimnicu_vilcea, 146).
road(craiova, pitesti, 138).
road(rimnicu_vilcea, pitesti, 97).
road(fagaras, bucharest, 211).
road(pitesti, bucharest, 101).
road(bucharest, giurgiu, 90).
road(bucharest, urziceni, 85).
road(urziceni, hirsova, 98).
road(urziceni, vaslui, 142).
road(hirsova, eforie, 86).
road(vaslui, iasi, 92).
road(iasi, neamt, 87).

% Bidirectional edges
connected(X, Y, D) :- road(X, Y, D).
connected(X, Y, D) :- road(Y, X, D).

% Goal predicate (change to test different destinations)
goal(bucharest).

% Straight-line distances to Bucharest (used in Lab 3 - A*)
sld(arad, 366).
sld(bucharest, 0).
sld(craiova, 160).
sld(dobreta, 242).
sld(eforie, 161).
sld(fagaras, 178).
sld(giurgiu, 77).
sld(hirsova, 151).
sld(iasi, 226).
sld(lugoj, 244).
sld(mehadia, 241).
sld(neamt, 234).
sld(oradea, 380).
sld(pitesti, 98).
sld(rimnicu_vilcea, 193).
sld(sibiu, 253).
sld(timisoara, 329).
sld(urziceni, 80).
sld(vaslui, 199).
sld(zerind, 374).
