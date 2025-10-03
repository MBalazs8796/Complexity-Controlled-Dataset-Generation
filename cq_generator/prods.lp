% symbol set def
terminal_symbol(parentOf;friendOf;siblingOf;child;adult).

non_terminal_symbol(edge; node).

symbol(S) :- non_terminal_symbol(S) .

symbol(S) :- terminal_symbol(S) .

%%%%%%%%%%%%%%%%%%%%%%%%%%%
% starting symbol
connected(u, k+1, k+2, 0, edge) .
connected(u, k+2, k+3, 0, edge) .
connected(u, k+1, k+3, 0, edge) .

%%%%%%%%%%%%%%%%%%%%%%%%%%%%

production(a).

condition(a, edge) .

add(a, N, N', D, parentOf, a1) :- exit1(a, N, D), exit2(a, N', D), derivation_step(D).

add(a, N, N, D, node, a2) :- exit1(a, N, D).

%add(a, N, N, D, node, a3) :- exit2(a, N, D).


index(a,a1) .
index(a,a2) .
%index(a,a3) .
index_size(a,2) .

%%%%%%%%%%%%%%%%%%%%%%%%%%%%

production(b).

condition(b, edge) .

add(b, N, N', D, friendOf, b1) :- exit1(b, N, D), exit2(b, N', D), derivation_step(D).

add(b, N, N, D, node, b2) :- exit1(b, N, D).

%add(b, N, N, D, node, b3) :- exit2(b, N, D).


index(b,b1) .
index(b,b2) .
%index(b,b3) .
index_size(b,2) .

%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%

production(aa).

condition(aa, edge) .

add(aa, N, N', D, parentOf, aa1) :- exit1(aa, N, D), exit2(aa, N', D), derivation_step(D).

%add(aa, N, N, D, node, aa2) :- exit1(aa, N, D).

add(aa, N, N, D, node, aa3) :- exit2(aa, N, D).


index(aa,aa1) .
%index(aa,aa2) .
index(aa,aa3) .
index_size(aa,2) .

%%%%%%%%%%%%%%%%%%%%%%%%%%%%

production(bb).

condition(bb, edge) .

add(bb, N, N', D, friendOf, bb1) :- exit1(bb, N, D), exit2(bb, N', D), derivation_step(D).

%add(bb, N, N, D, node, bb2) :- exit1(bb, N, D).

add(bb, N, N, D, node, bb3) :- exit2(bb, N, D).


index(bb,bb1) .
%index(bb,bb2) .
index(bb,bb3) .
index_size(b,2) .

%%%%%%%%%%%%%%%%%%%%%%%%%%%%

production(c).

condition(c, edge) .

add(c, N, N', D, edge, c1) :- exit1(c, N, D), node(N'), N!=N', not exit2(c, N', D), derivation_step(D).

add(c, N, N', D, edge, c2) :- add(c, N'', N, D, _, c1), exit2(c, N', D), N!=N',derivation_step(D).

index(c,c1) .
index(c,c2) .
index_size(c,2) .


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

production(d).

condition(d, edge) .

add(d, N, N', D, edge, d1) :- exit1(d, N, D), exit2(d,N', D) .

add(d, N, N', D, edge, d2) :- add(d, N'', N, D, _, d1), N'' != N', node(N') .

index(d,d1) .
index(d,d2) .
index_size(d,2) .


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

production(e).

condition(e, edge) .

add(e, N, N', D, edge, e1) :-  exit1(e, N, D), node(N'), N!=N', not exit2(e, N', D), derivation_step(D).

add(e, N, N', D, edge, e2) :- add(e, N'', N, D, _, e1), exit2(e, N', D), N!=N',derivation_step(D).

add(e, N, N', D, edge, e3) :- exit1(e, N, D), exit2(e, N', D) .

index(e,e1) .
index(e,e2) .
index(e,e3) .
index_size(e,3) .

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

production(f).

condition(f, node) .

add(f, N, N, D, adult, f1) :-  exit1(f, N, D), exit2(f, N, D) .

index(f,f1) .
index_size(f,1) .

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

production(g).

condition(g, node) .

add(g, N, N, D, child, g1) :-  exit1(g, N, D), exit2(g, N, D) .

index(g,g1) .
index_size(g,1) .

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

production(j) .

condition(j, edge) .

add(j, N, N', D, siblingOf, j1) :- exit1(j, N, D), exit2(j, N', D), derivation_step(D).

index(j,j1) .
index_size(j,1) .

%%%%%%%%%%%%%%%%%%%%%%%%%%%%

production(kk).

condition(kk, edge) .

add(kk, N, N', D, friendOf, k1) :- exit1(kk, N, D), exit2(kk, N', D), derivation_step(D).

index(kk,k1) .
index_size(kk,1) .

%%%%%%%%%%%%%%%%%%%%%%%%%%%%

production(l).

condition(l, edge) .

add(l, N, N', D, siblingOf, l1) :- exit1(l, N, D), exit2(l, N', D), derivation_step(D).

add(l, N, N, D, node, l2) :- exit1(l, N, D).

%add(l, N, N, D, node, l3) :- exit2(l, N, D).

index(l,l1) .
index(l,l2) .
%index(l,l3) .
index_size(l,2) .


%%%%%%%%%%%%%%%%%%%%%%%%%%%%

production(ll).

condition(ll, edge) .

add(ll, N, N', D, siblingOf, ll1) :- exit1(ll, N, D), exit2(ll, N', D), derivation_step(D).

%add(ll, N, N, D, node, ll2) :- exit1(ll, N, D).

add(ll, N, N, D, node, ll3) :- exit2(ll, N, D).

index(ll,l1) .
%index(ll,l2) .
index(ll,l3) .
index_size(ll,2) .


%%%%%%%%%%%%%%%%%%%%%%%%%%%%

production(m).

condition(m, edge) .

add(m, N, N', D, parentOf, m1) :- exit1(m, N, D), exit2(m, N', D), derivation_step(D).

index(m,m1) .
index_size(m,1) .

%%%%%%%%%%%%%%%%%%%%%%%%%%%%


:- connected(_, N, N', k, parentOf), connected(_, N, N, k, child) .

:- connected(_, N, N', k, parentOf), connected(_, N', N', k, child) .

:- connected(_, N, N', k, friendOf), connected(_, N, N, k, child), connected(_, N', N', k, adult) .

%:- not occ(a, 1) .


%:- connected(_, N, N', k, _), not connected(_, N, N, k, _), node(N) .