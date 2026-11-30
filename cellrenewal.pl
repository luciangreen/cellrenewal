%% cellrenewal - Cell-population renewal dynamics
%% Based on: Immortality, Medicine
%% Author: Lucian Green, with Claude (Opus 5.5)

run(renew(N0, D, R, T), Traj) :- traj(T, N0, D, R, Traj).

traj(0, N, _, _, [N]) :- !.
traj(T, N, D, R, [N|Ns]) :- N1 is N - N*D//100 + R, T1 is T - 1, traj(T1, N1, D, R, Ns).
