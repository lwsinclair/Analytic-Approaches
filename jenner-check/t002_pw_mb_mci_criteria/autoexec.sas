/* jenner-check autoexec for t002_pw_mb_mci_criteria
   Caps row output and stands a small mock NP-summary dataset into the in1
   libname the original script reads (in1.np_summary_through2022_18053). The
   mock carries the columns this program references: the cohort/key fields
   (id, idtype, examdate), the adjustment covariates (age, educg), and the
   raw NP summary scores it residualizes and log-transforms (trailsa, trailsb,
   bnt30, hvot, LMd, LMr, Sim, vrd, vrr). idtype=1 (Gen 2) is selected by the
   program, so all rows carry idtype=1. The analytic logic is unchanged. */
options obs=100;

libname in1 "./in1";

data in1.np_summary_through2022_18053;
  input id idtype examdate :date9. age educg
        trailsa trailsb bnt30 hvot LMd LMr Sim vrd vrr;
  format examdate date9.;
  datalines;
101 1 12MAR2018 62 2  48  92 28 28 12 14 18 24 26
102 1 04JUN2018 68 1  61 118 26 25  9 11 15 18 21
103 1 19SEP2018 71 3  39  77 29 30 15 17 27 27 31
104 1 22NOV2018 59 2  53 101 27 27 11 13 21 22 25
105 1 07JAN2019 74 1  74 140 24 23  7  9 15 15 19
106 1 16MAR2019 66 3  41  84 29 29 14 16 26 26 30
107 1 28MAY2019 70 2  56 108 27 26 10 12 20 20 24
108 1 09AUG2019 63 1  64 122 25 24  8 10 17 17 21
109 1 25OCT2019 77 3  45  95 28 28 13 15 25 25 29
110 1 11JAN2020 61 2  50  98 28 27 12 14 23 23 27
111 1 03MAR2020 69 1  58 116 26 25  9 11 19 19 23
112 1 27APR2020 72 3  36  74 30 30 16 18 28 28 32
113 1 14JUN2020 58 2  52 102 27 26 11 13 22 22 26
114 1 30JUL2020 75 1  78 145 23 22  6  8 14 14 18
115 1 18SEP2020 65 3  43  88 29 29 14 16 27 26 30
116 1 02NOV2020 73 2  57 109 26 24  8 10 20 20 24
117 1 21DEC2020 64 1  62 120 25 25  7  9 16 16 20
118 1 09FEB2021 78 3  44  93 28 28 13 15 24 24 28
119 1 26MAR2021 60 2  49  96 28 27 13 14 23 23 27
120 1 12MAY2021 67 1  55 110 26 25  9 11 18 18 22
121 1 28JUN2021 70 3  38  78 29 31 15 17 27 27 31
122 1 13AUG2021 76 2  60 118 25 24  8 10 21 21 25
123 1 29SEP2021 62 1  47  90 28 28 12 14 23 23 27
124 1 15NOV2021 71 3  42  86 29 29 14 16 26 25 29
;
run;
