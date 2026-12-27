# USD millions. Inputs are the published one-decimal snapshot.
clubs <- read.csv("data/payroll.csv",stringsAsFactors=FALSE)
stopifnot(nrow(clubs)==30,!anyNA(clubs),!anyDuplicated(clubs$abbr),
          !anyDuplicated(clubs$team),all(clubs$payroll>0))
scenario <- function(floor_m=180.2,cap_m=258.2,data=clubs) {
  stopifnot(length(floor_m)==1,length(cap_m)==1,is.finite(floor_m),
            is.finite(cap_m),floor_m>=0,cap_m>=floor_m)
  data$target <- pmin(cap_m,pmax(floor_m,data$payroll))
  data$change <- round(data$target-data$payroll,8)
  data$status <- ifelse(data$change>0,"Below floor",
                        ifelse(data$change<0,"Above cap","In range"))
  data
}
summarize_gaps <- function(x) {
  v <- x$change
  c(below=sum(v>0),inside=sum(v==0),above=sum(v<0),
    additions=sum(v[v>0]),reductions=-sum(v[v<0]),net=sum(v))
}
full <- scenario()
single <- scenario(floor_m=180.2*.90)
comparison <- rbind(Full=summarize_gaps(full),Single_year=summarize_gaps(single))
print(comparison)
stopifnot(all(abs(comparison[1,]-c(12,10,8,661.7,511.9,149.8))<1e-7),
          all(scenario(data=data.frame(payroll=c(180.2,258.2)))$change==0),
          abs(sum(full$target)-sum(full$payroll)-sum(full$change))<1e-7)
