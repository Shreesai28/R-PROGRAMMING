"""## basic arithmetic operators----
2+3 # we added 2 in 3
x = 2
y = 3
x + y
x * y
x ^ y
x?3
x/3
### some other operators----
a <- 2
b <- 4+2
b
print(b)

a*2+b-(3^2)/(10*300)
x <- 9:20 # integer
print(x)
"""
list_1<- list(x = c(10,20,30),
               y = c("a", "b","c"),
               z = c(TRUE, FALSE))
print(list_1)               

"""
df=data.frame(
 geneID=c("A","B","C","D"),
 expression=c(10.0,11.5,12.5,20.5)
)
sorted_df=("A")
sorted_df=df[order(-df$expression),]
print(sorted_df)
"""
df=data.frame(
  geneID = C("A","B","C","D"),
  expression = c(10.5,11.5,12.5,10.5)
)
  