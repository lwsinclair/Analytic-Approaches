/* jenner-check autoexec for t001_adjusted_z_scores
   Caps row output and stands in a small mock NP-summary dataset for the
   external libname (in1.np_summary_through2022_18053) the original script reads.
   The mock carries exactly the columns the script references: the adjustment
   covariates (age, sex, educg), the grouping variable (employment), and the
   12 NP summary-score dependent variables. Twenty-four synthetic rows are
   enough to exercise PROC REG, the residual standardization, and the group
   summary in PROC SQL. The script's logic is unchanged. */
options obs=100;

libname in1 "./in1";

data in1.np_summary_through2022_18053;
  input id employment age sex educg
        LMi LMd VRi VRd PASi PASd DSF DSB BNT30 FAS FAS_Animal HVOT;
  datalines;
1  0  62 1 2  14 12 28 24  9  7  9  6 28 42 19 28
2  1  68 2 1  11  9 22 18  7  5  8  5 26 36 16 25
3  2  71 1 3  17 15 31 27 11  9 10  7 29 48 22 30
4  3  59 2 2  13 11 25 21  8  6  8  6 27 40 18 27
5  4  74 1 1   9  7 19 15  6  4  7  4 24 33 14 23
6  5  66 2 3  16 14 30 26 10  8 10  7 29 46 21 29
7  6  70 1 2  12 10 24 20  8  6  9  6 27 41 18 26
8  10 63 2 1  10  8 21 17  7  5  7  5 25 35 15 24
9  11 77 1 3  15 13 29 25 10  8 10  7 28 45 20 29
10 0  61 2 2  14 12 27 23  9  7  9  6 28 43 19 28
11 1  69 1 1  11  9 23 19  7  5  8  5 26 37 16 25
12 2  72 2 3  18 16 32 28 12 10 11  8 30 49 23 31
13 3  58 1 2  13 11 26 22  9  7  9  6 27 41 18 27
14 4  75 2 1   8  6 18 14  5  3  6  4 23 32 13 22
15 5  65 1 3  16 14 30 26 11  9 10  7 29 47 22 30
16 6  73 2 2  12 10 24 20  8  6  8  6 26 39 17 26
17 10 64 1 1  10  8 20 16  6  4  7  5 25 34 15 24
18 11 78 2 3  15 13 28 24 10  8 10  7 28 44 20 28
19 0  60 1 2  13 11 27 23  9  7  9  6 28 42 19 27
20 1  67 2 1  11  9 22 18  7  5  8  5 26 36 16 25
21 2  70 1 3  17 15 31 27 11  9 10  7 29 48 22 30
22 3  76 2 2  10  8 21 17  7  5  7  5 25 37 16 24
23 4  62 1 1  12 10 23 19  8  6  8  6 27 40 18 26
24 5  71 2 3  16 14 29 25 10  8 10  7 29 46 21 29
;
run;
