%web_drop_table(WORK.survival_analysis);

FILENAME REFFILE '/home/u64366633/sasuser.v94/survival_analysis.csv';

PROC IMPORT DATAFILE=REFFILE
	DBMS=CSV
	OUT=WORK.survival_analysis
	REPLACE;
	GETNAMES=YES;
RUN;

/*--- 1. Dataset Structure ---*/
TITLE "1. PROC CONTENTS - Dataset Structure";
PROC CONTENTS DATA=WORK.survival_analysis; 
RUN;

/*--- 2. Normality Test on Tenure (All Observations) ---*/
TITLE "2. PROC UNIVARIATE - Normality Test on Tenure (All Observations)";
PROC UNIVARIATE Data = survival_analysis Normal Plot; 
   Var tenure; 
   Cdfplot tenure; 
RUN; 

/*--- 3. Tenure Distribution - Uncensored Only ---*/
TITLE "3. PROC UNIVARIATE - Tenure Distribution (Uncensored Only, censor=0)";
PROC UNIVARIATE Data = survival_analysis (where=(censor=0)); 
   Var tenure; 
   Cdfplot tenure; 
RUN;

/*--- 4. Correlation Analysis ---*/
TITLE "4. PROC CORR - Correlation Analysis Among Explanatory Variables";
PROC CORR Data = survival_analysis; 
   Var Risk_appetite Fund_performance Inv_potential Inv_involvement 
       AUM Complex_prod Complaints; 
RUN;

/*--- 5. Non-parametric Survival Analysis - Baseline Kaplan-Meier ---*/
TITLE "5. PROC LIFETEST - Baseline Kaplan-Meier Survival Estimate";
PROC LIFETEST Data=Survival_Analysis Plots=survival; 
   Time tenure*censor(1); 
RUN;

TITLE;