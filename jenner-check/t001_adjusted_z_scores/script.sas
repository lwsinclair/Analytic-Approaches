/******************************************************************************
Adjusted Z-scores for NP summary scores
(adapted for jenner-check: the in1 libname is provided by autoexec.sas, which
 also stages a small mock np_summary_through2022_18053 dataset in WORK; the
 analytic logic below is unchanged from the original)
******************************************************************************/

/*This macro requires you to first identify a subset of participants and assign them using the variable group.
You can also use the variable ID instead if you want to get the Z-score for a specific participant*/

/*In this example, participants are assigned to group based on employment status*/

data np_summary;
set in1.np_summary_through2022_18053;
if employment in (0,1,6,10,11) then group = 1;
else if employment in (2,3,4,5) then group = 2;
else group = 3;
run;

%macro CalculateZScores(DV);
  /* Fit the Linear Regression Model */
  PROC REG DATA=np_summary;
    MODEL &DV = age sex educg;
    OUTPUT OUT=RegResults PREDICTED=Pred&DV RESIDUAL=Residuals&DV;
  RUN;

  /* Calculate Adjusted Z-Scores */
  PROC SQL;
    CREATE TABLE YourDataWithZScores AS
    SELECT *,
           (Residuals&DV - MEAN(Residuals&DV)) / STD(Residuals&DV) AS Adjusted_Z_Score&DV
    FROM RegResults;
  QUIT;

  /* Filter the dataset to select participants in a specific group
  You can also use the variable ID instead if you want to get the Z-score for a specific participant*/
DATA GroupData&DV;
    SET YourDataWithZScores;
    WHERE Group = 2; /* Change this to the appropriate filter condition */
  RUN;

  /* Calculate the mean and standard deviation of Z-scores the specific group */
  PROC SQL;
    SELECT MEAN(Adjusted_Z_Score&DV) AS Mean_Z_Score&DV,
           STD(Adjusted_Z_Score&DV) AS StdDev_Z_Score&DV
    FROM GroupData&DV;
  QUIT;
%mend;

/* Example of using the macro for a dependent variable.
   The original program calls %CalculateZScores once per NP summary score
   (LMi, LMd, VRi, ..., HVOT). This bundle invokes it for one representative
   score (LMd, Logical Memory delayed recall) so the run exercises the whole
   pipeline end to end -- PROC REG adjustment, PROC SQL standardization, the
   group filter, and the group-level summary -- against the bundled sample.
   Add the remaining %CalculateZScores(...) calls to reproduce every score. */
%CalculateZScores(LMd);
