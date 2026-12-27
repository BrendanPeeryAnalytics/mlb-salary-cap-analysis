# Portable version of the original class graphic using team abbreviations.
library(ggplot2)
library(grid)
source("scripts/analysis.R")
salary_floor <- 180.2
salary_cap <- 258.2
teams <- full[order(-full$payroll),]
teams$x <- seq_len(nrow(teams))


teams$gap <- sprintf("%+.1f",teams$change)
teams$gap[teams$change==0] <- ""
teams$label_y <- teams$payroll + ifelse(teams$change<0,30,-30)
red <- "#A33626"
ink <- "#181814"
paper <- "#FAF5EC"
teams$arrow_color <- ifelse(teams$change<0,red,ink)
cuts <- subset(teams,change<0)
adds <- subset(teams,change>0)
inside <- sum(teams$change==0)
headline <- "sans"
body_font <- "sans"

# Plot positions use actual payroll dollars in millions. Labels use slide coordinates.
draw_chart <- function() {
  max_y <- max(480, salary_cap + 48, teams$payroll + 45)
  # Only draw arrows long enough to clear their logo. Every gap gets a label.
  long <- subset(teams, abs(change) > 25*max_y/480)
  p <- ggplot(teams,aes(x,payroll)) +
    annotate("rect", xmin=.5,xmax=30.5,ymin=salary_floor,ymax=salary_cap,fill="#EEE4CE") +
    geom_vline(xintercept=1:30, color="#E2DBCF",linewidth=.24,linetype="dotted") +
    geom_hline(yintercept=seq(0,max_y,100),color="#D7CFC1",linewidth=.32) +
    geom_hline(yintercept=salary_cap,color=red,linewidth=.65,linetype="dashed") +
    geom_hline(yintercept=salary_floor,color=ink,linewidth=.65,linetype="dashed") +
    geom_segment(data=long,aes(xend=x,yend=target,color=arrow_color),
                 linewidth=1.1,arrow=arrow(length=unit(3.3,"mm"),type="closed")) +
    geom_point(shape=21,fill="white",color="#C2B9AC",size=12.4,stroke=.45) +
    geom_text(aes(y=label_y,label=gap,color=arrow_color),size=4.75,fontface="bold") +
    scale_color_identity() +
    coord_cartesian(xlim=c(.5,30.5),ylim=c(0,max_y),expand=FALSE,clip="off") +
    theme_void() + theme(plot.margin=margin(0,0,0,0))
  p <- p + geom_text(aes(label=abbr,color=color),size=3.6,fontface="bold")
  grid.newpage()
  grid.rect(gp=gpar(fill=paper,col=NA))
  label <- function(x,y,txt,size,col=ink,align="left",bold=FALSE,font=body_font) {
    grid.text(txt,x=x/1920,y=1-y/1080,just=c(align,"centre"),
              gp=gpar(fontfamily=font,fontsize=size,col=col,fontface=if(bold)"bold" else "plain"))
  }
  label(58,47,"MLB  /  NOVEMBER 2026 PROPOSAL",19,red,bold=TRUE)
  label(55,125,"20 TEAMS OUTSIDE THE PROPOSED RANGE",if(headline=="Impact") 60 else 40,font=headline,bold=headline!="Impact")
  label(58,207,"2026 tax payrolls compared with the proposed 2028 limits. Labels show the gap to the nearest limit in millions of dollars.",19)
  print(p,vp=viewport(x=900/1920,y=1-520/1080,width=1560/1920,height=560/1080),newpage=FALSE)
  if (salary_cap==258.2 && salary_floor==180.2 && teams$abbr[1]=="LAD" && teams$abbr[30]=="MIA" && teams$payroll[1]==433.1 && teams$payroll[30]==84.4) {
    label(869,301,"LOS ANGELES DODGERS",17,"#005A9C",bold=TRUE)
    label(869,344,"$174.9M above the cap",24,ink,bold=TRUE)
    label(1314,301,"MIAMI MARLINS",17,"#006B86",bold=TRUE)
    label(1314,344,"$95.8M below the floor",24,ink,bold=TRUE)
  }
  y_at <- function(pay) 800-pay*560/max_y
  for(v in seq(0,max_y,100)) label(102,y_at(v),if(v==0)"$0" else paste0("$",v,"M"),17,"#5A554D","right")
  for(i in 1:30) label(120+52*(i-.5),836,teams$abbr[i],15.5,teams$color[i],"center",TRUE)
  for(v in c(salary_cap,salary_floor)){
    color <- if(v==salary_cap)red else ink
    label(1701,y_at(v)-18,if(v==salary_cap)"CAP" else "FLOOR",19,color,bold=TRUE)
    label(1701,y_at(v)+17,sprintf("$%.1fM",v),24,color,bold=TRUE)
  }
  grid.lines(x=c(.03,.97),y=rep(1-870/1080,2),gp=gpar(col="#BBAC92",lwd=1.5))
  label(58,921,sprintf("%d TEAMS ABOVE BY $%.0fM",nrow(cuts),-sum(cuts$change)),if(headline=="Impact")40 else 29,red,font=headline,bold=headline!="Impact")
  label(960,921,paste(inside,"IN RANGE"),if(headline=="Impact")40 else 29,"#635D53","center",font=headline,bold=headline!="Impact")
  label(1862,921,sprintf("%d TEAMS BELOW BY $%.0fM",nrow(adds),sum(adds$change)),if(headline=="Impact")40 else 29,ink,"right",font=headline,bold=headline!="Impact")
  label(58,985,"This snapshot uses the full floor. The proposal allows 90% in one year if teams meet the full floor over three years.",20)
  label(58,1035,"2026 luxury tax payrolls via Spotrac and RotoWire. Proposal details from MLB and AP. Created with R code.",15,"#665E52")
  invisible(p)
}

ragg::agg_png("figures/comparison.png",width=3840,height=2160,res=192,background=paper)
tryCatch(draw_chart(),finally=dev.off())
