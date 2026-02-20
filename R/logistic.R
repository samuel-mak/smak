

logistic <- function(x, a, b, D = 1){
	1/(1 + exp(-D*a*(x - b)))
}
