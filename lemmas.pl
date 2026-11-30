% Machine-checked lemmas for cellrenewal: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(length).
lemma_name(monotone_orbit).
lemma_name(never_negative).

lemma(length, renew(_, _, _, T), Tr) :- L is T + 1, length(Tr, L).
% the update map f(n) = n - floor(nd/100) + r is nondecreasing (d =< 100), so orbits are monotone
lemma(monotone_orbit, _, Tr) :- ( nondec(Tr) ; noninc(Tr) ), !.
lemma(never_negative, _, Tr) :- forall(member(N, Tr), N >= 0).
nondec([]). nondec([_]). nondec([A,B|T]) :- A =< B, nondec([B|T]).
noninc([]). noninc([_]). noninc([A,B|T]) :- A >= B, noninc([B|T]).
