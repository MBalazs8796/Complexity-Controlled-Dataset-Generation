%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% generate all connections

{occ(A,D) : production(A)} = 1 :- derivation_step(D) .

%adding may create connections
{connected(T, N, N', D, S)} :- occ(A,D), add(A, N, N', D, S, T) .

% things that were connected stay connected, but lose tag
{connected(u, N, N', D, S)} :- connected(_, N, N', D-1, S), D < k+1 .

%no reversing
:- connected(_, N, N', D, _), connected(_, N', N, D, _), N' != N.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% limit connections

% generate exactly index size connections
{connected(T, N, N', D, S) : add(A, N, N', D, S, T)} = I:- occ(A,D), index_size(A,I) .

% each connection must be used exactly once
:- connected(T, _, _, D, _), T != u, #count { N, N', S : connected(T, N, N', D, S) } > 1.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%handle replacement

% readded must be kept
:- replace(A, N, N', D, S), connected(T, N, N', D, S), index(A, T), not connected(u, N, N', D+1, S).

:- replace(A, N, N', D, S), not connected(T, N, N', D, S) , index(A, T), connected(u, N, N', D+1, S) . 

%replace exactly once
{replace(A, N, N', D, S) : node(N), node(N'), non_terminal_symbol(S)} = 1 :- derivation_step(D), occ(A,D).

%can't replace unless occured
:- replace(A, N, N', D, S), not occ(A,D) .

%if not replaced then keep
:- connected(_, N, N', D, S), not connected(_, N, N', D+1, S), not replace(_, N, N', D, S), D < k .

%can only replace edges that meet the condition
:- replace(A, N, N', D, S), connected(_, N, N', D, S), not condition(A, S), occ(A, D) .

%can only replace non-new edge
:- replace(A, N, N', D, S), not connected(u, N, N', D, S) .

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% cohesion rules

% exits are the nodes in which the edge ended
exit1(A, N, D) :- replace(A, N, _, D, _) .

exit2(A, N, D) :- replace(A, _, N, D, _) .

% exits can't be the same
%:- exit1(A,N,D), exit2(A,N',D), N=N' .

% the "new" nodes must not yet be connected, unless they are the exit nodes
:- connected(A, N, _, D ,_), connected(_, _, N, D-1, _), not exit1(_, N, D), not exit2(_, N, D), index(_, A) .

:- connected(A, _, N, D ,_), connected(_, _, N, D-1, _), not exit1(_, N, D), not exit2(_, N, D), index(_, A) .

:- connected(A, N, _, D ,_), connected(_, N, _, D-1, _), not exit1(_, N, D), not exit2(_, N, D), index(_, A) .

:- connected(A, _, N, D ,_), connected(_, N, _, D-1, _), not exit1(_, N, D), not exit2(_, N, D), index(_, A) .


%currently added edges must be connected to at least one other edge being added, except if both ends are exit nodes
shares_node(T,D,T') :- 
    connected(T, N, N', D, _), 
    connected(T', M, M', D, _), 
    N=M, 
    T != T'.

shares_node(T,D,T') :- 
    connected(T, N, N', D, _), 
    connected(T', M, M', D, _), 
    N=M', 
    T != T'.

shares_node(T,D,T') :- 
    connected(T, N, N', D, _), 
    connected(T', M, M', D, _), 
    N'= M, 
    T != T'.

shares_node(T,D,T') :- 
    connected(T, N, N', D, _), 
    connected(T', M, M', D, _), 
    N'=M', 
    T != T'.

:- occ(A,D), not shares_node(T,D,T'), index(A,T), index(A,T'), T!=T' .

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%terminal req
:- connected(I, _, _, k, S), non_terminal_symbol(S), occ(A,D), index(A, I) .

:- {connected(_, N, N', k, S) : non_terminal_symbol(S)} > 1, occ(A,k), index_size(A, I) .
