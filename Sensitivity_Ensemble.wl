Module[
  {r = 1/4, c = 18, h = 500, e = 7/200, baselineMu = 7/25,
   startingPairs = {{650, 12}, {520, 12}, {780, 12}, {650, 9}, {650, 15}, {520, 9}, {780, 15}},
   metrics, initial, mortality, headers, result, folder, output, i = 0, path},
  metrics[k_, {m0_, w0_}, mu_, {start_, end_}, step_, goal_] := Module[
    {m, w, t, intake, sol, times, values, limits},
    intake = c m[t]/(h + m[t]);
    sol = NDSolveValue[{m'[t] == r m[t] (1 - m[t]/k) - intake w[t],
      w'[t] == (e intake - mu) w[t], m[0] == m0, w[0] == w0},
      {m, w}, {t, 0, end}, WorkingPrecision -> 35,
      AccuracyGoal -> goal, PrecisionGoal -> goal, MaxSteps -> Infinity];
    If[!MatchQ[sol, {_InterpolatingFunction, _InterpolatingFunction}] ||
      !AllTrue[sol, #["Domain"][[1, 2]] >= end &], Abort[]];
    times = N[Range[start, end, step], 35];
    values = (# /@ times) & /@ sol;
    If[Min[values] < 0, Abort[]];
    limits = MinMax /@ values;
    Flatten[({First[#], Last[#] - First[#]} &) /@ limits]
  ];
  initial = Catenate[Table[
    With[{normal = metrics[k, pair, baselineMu, {400, 600}, 1/20, 17],
          tight = metrics[k, pair, baselineMu, {400, 600}, 1/20, 22]},
      Join[{"Initial conditions", k}, pair, {N[baselineMu], 400, 600, 0.05},
        N[normal], {N[Max[Abs[normal - tight]]], 1300}]],
    {k, {900, 1750}}, {pair, startingPairs}]];
  mortality = Table[
    With[{normal = metrics[1200, {650, 12}, mu, {3500, 4000}, 1/10, 17],
          tight = metrics[1200, {650, 12}, mu, {3500, 4000}, 1/10, 22]},
      Join[{"Mortality", 1200, 650, 12, N[mu], 3500, 4000, 0.1},
        N[normal], {N[Max[Abs[normal - tight]]], N[h + 2 mu h/(e c - mu)]}]],
    {mu, baselineMu {9/10, 1, 11/10}}];
  headers = {"test", "K_moose", "initial_moose", "initial_wolves", "wolf_mortality_per_year",
    "window_start_year", "window_end_year", "sample_step_year",
    "moose_min", "moose_peak_to_trough", "wolf_min", "wolf_peak_to_trough",
    "max_metric_change_goals_17_to_22_individuals", "candidate_K_moose"};
  result = Prepend[Join[initial, mortality], headers];
  folder = DirectoryName[$InputFileName];
  path[n_] := FileNameJoin[{folder,
    "Sensitivity_Ensemble_Stats" <> If[n == 0, "", "_" <> ToString[n]] <> ".csv"}];
  While[FileExistsQ[path[i]], i++];
  output = path[i];
  If[Export[output, result, "CSV"] === $Failed, Abort[]];
  Print["Initial-condition rows: ", Length[initial], "; mortality rows: ", Length[mortality]];
  Print["Largest change after tightening: ", N[Max[Join[initial, mortality][[All, 13]]], 8]];
  Print[output];
]
