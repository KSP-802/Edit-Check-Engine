ae <- read.csv("data/ae.csv", stringsAsFactors=FALSE)
lb <- read.csv("data/lb.csv", stringsAsFactors=FALSE)
ae$AESTDT <- as.Date(ae$AESTDT); ae$AEENDT <- as.Date(ae$AEENDT)
queries <- data.frame(Rule=character(), Description=character(), USUBJID=character())
ae_flag <- ae[ae$AEENDT < ae$AESTDT,]
if(nrow(ae_flag)>0){
  queries <- rbind(queries, data.frame(Rule="AE01", Description="AE end date < start date", USUBJID=ae_flag$USUBJID))
}
lb_flag <- lb[lb$LBSTAT=="ABNORMAL" & (is.na(lb$LBORRES) | lb$LBORRES==""),]
if(nrow(lb_flag)>0){
  queries <- rbind(queries, data.frame(Rule="LB01", Description="LB value missing for abnormal result", USUBJID=lb_flag$USUBJID))
}
write.csv(queries, "outputs/query_log_r.csv", row.names=FALSE)
cat("✅ R wrote outputs/query_log_r.csv\n")
