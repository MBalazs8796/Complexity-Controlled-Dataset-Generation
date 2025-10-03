node(1..n) .
edgeLabel(parentOf;friendOf;siblingOf) .
class(child;adult) .

{edge(N, N', L) :  edgeLabel(L),  node(N'), N' != N } > 0 :- node(N) .

{hasClass(N, C)} :- node(N), class(C) .

{hasClass(N, C) : node(N), class(C)} > cl .

:- edge(N, N', _), edge(N', N, _) .

:- edge(N, N', K), edge(N, N', K'), K != K' .

reachable(N,N') :- edge(N, N', L), N != N' .
reachable(N, M) :- reachable(N, N'), edge(N', M, L) .

cyclic(N) :- reachable(N, N) .

:- not reachable(N, N'), node(N), node(N').

%:- not cyclic(N), node(N) .

:- not {cyclic(N) : node(N)} > c .

{ clique_node(N) : node(N) } = k.

:- clique_node(X), clique_node(Y), X < Y, not {edge(X, Y, L) : edgeLabel(L)} > 0 .

{ edge(N,N',K) : node(N), node(N'), edgeLabel(K), N != N' } > d * n.

%%%%%%%%%%%%%%%%%%%%%%%%%%

:- hasClass(N, child), edge(N, N', parentOf) .

:- hasClass(N, child), hasClass(N', adult), edge(N, N', friendOf); edge(N, N', friendOf) .

:- hasClass(N, child), hasClass(N, adult) .

:- hasClass(N, child), hasClass(N', adult), edge(N', N, parentOf), edge(N, N', siblingOf);edge(N', N, siblingOf) .


:- not {hasClass(N, adult) : node(N)} > p .
%:- not {hasClass(N, child) : node(N)} < p .
:- not {hasClass(N, child) : node(N)} >= n - p - 1.

:- not {edge(N, N', parentOf) : node(N), node(N')} > c .
