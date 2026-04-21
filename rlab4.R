#lets create a simple dataset of gene expression under two condition
  gene = c("TP53","BRCA1","MYC","EGFR", "KRAS")
  cond1 = c(5.4,6.2,7.1,5.8,4.9)
  cond2 = c(4.1,6.9,6.5,6.0,5.5)

biological_data = data.frame(gene,cond1,cond2)#combine biological dataframe
print(biological_data)#view dataset
#2. export the datset as csv file
write.csv(biological_data,"biological_data.csv",row.names = FALSE)
getwd()
#3 import the dataset from csv
data = read.csv("biological_data.csv")
head(data)#first few rows
str(data)#check the structure
#summary stastistics (gives the landscape)
summary(data)
mean_A = mean(data$cond1)#mean of each condition# meanA is object mean is function #$is selecting columns
mean_B = mean(data$cond2)
median_A = median(data$cond1)
sd_A = sd(data$cond1)
#print summary results
cat("mean of cond1 =", mean_A, "\n")  #comcatinating mans joining
cat("mean of cond2 =", mean_B, "\n")
cat("median of cond1 =", median_A, "\n")
cat("standard deviation of cond2 =", sd_A, "\n")
# derived variable (fold change)
data$foldchange = data$cond1/data$cond2
#label as upregulated or downregulated
data$regulation = ifelse(data$foldchange >1, "upregulated","downregulated")
#view updated dataset
print(data)
# tabulation and contigency tables (between 2 categorical data)
table(data$regulation)
#example of combining two categorical vectors
species = c("human","human","mouse", "mouse","zebrafish")
condition = c("A","B","A","B","A")
#create a contigency table
tab = table(species,condition)
print(tab)
#cross-tabulation with totals
addmargins(tab) #sums up
#explorartory data analysis (EDA)
#basic plots
hist(data$cond1,main = "distribution of cond1",
     col = "skyblue", xlab = "expression level")
#hist(input , main, colour , xaxis)
hist(data$cond2,main = "distribution of cond2" , col = "lightgreen", xlab = "expression level") 
#boxplot comaprison
boxplot(data$cond1,data$cond2, names = c("cond1" , "cond2"),
        col = c("pink","lightblue"),
        main = "gene expression comparison")
#scatter plot between two conditions
plot(data$cond1,data$cond2,
     xlab = "cond1" , ylab = "cond2",
     main = "scatter plot of expression levels",
     pch = 2, col = "red") #we can change the pch whtever we want
#8. combine gene name with formatted text
for(i in 1 : nrow(data)) {
  s = paste(data$gene[i],"has fold change =", round(data$foldchange[i], 2),
            "and is" , data$regulation[i])
  print(s) # s is global regardless of it is the jail or not above even is pritnes is after the curly brackets
}
#9.apply and mapply examples
data$meanexpr = apply(data[,c("cond1","cond2")],1,mean)#finding mean across conditions forn each gene
mapply(function(x,y,z) ((x+y)/2) + z, data$cond1,data$cond2,
       MoreArgs = list(z=1))
#10.final view of data
print(data)

#end of the experiment
