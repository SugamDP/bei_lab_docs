father(mike, john). % Mike is father of John
father(john, mary). % John is father of Mary
father(mike,johny).
father(john, tom).
father(mike, jasmin).
mother(anna, john).
mother(susan, mary).
mother(susan, tom).

% ■■■ FACTS: Gender ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■
male(mike). male(john). male(tom). male(johny).
female(anna). female(susan). female(mary). female(jasmin).

% ■■■ FACTS: Ages ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■
age(mike, 65). age(anna, 60). age(john, 35). age(johny,38).
age(susan, 32). age(mary, 10). age(tom, 8). age(jasmin, 25).

% ■■■ RULES ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■
parent(X, Y) :- father(X, Y).
parent(X, Y) :- mother(X, Y).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \== Y.
son(X, Y) :- parent(Y, X), male(X).
daughter(X, Y) :- parent(Y, X), female(X).
uncle(X,Y) :- parent(Z,Y), sibling(X,Z), male(X).
aunt(X,Y) :- parent(Z,Y), sibling(X,Z), female(X).


% Recursive ancestor rule
ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

% Check if someone is adult
adult(X) :- age(X, A), A >= 18.

% Cousin relationship
cousin(X, Y) :- parent(A, X), parent(B, Y), sibling(A, B).


% Check older
older(X,Y) :- age(X, AX), age(Y, AY), AX > AY.


