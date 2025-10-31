/* AE end < start; LB abnormal missing value */
proc import datafile="data/ae.csv" out=work.ae dbms=csv replace; guessingrows=MAX; run;
proc import datafile="data/lb.csv" out=work.lb dbms=csv replace; guessingrows=MAX; run;

data work.ae_flag;
    set work.ae;
    if AEENDT < AESTDT then output;
run;

data work.lb_flag;
    set work.lb;
    if LBSTAT='ABNORMAL' and (LBORRES='' or missing(LBORRES)) then output;
run;

data work.queries;
    length Rule $4 Description $60 USUBJID $7;
    set work.ae_flag(in=a) work.lb_flag(in=b);
    if a then do; Rule='AE01'; Description='AE end date < start date'; end;
    if b then do; Rule='LB01'; Description='LB value missing for abnormal result'; end;
run;
proc export data=work.queries outfile="outputs/query_log_sas.csv" dbms=csv replace; run;
