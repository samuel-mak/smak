summed_logistic <- function(x, ...) {
	sapply(
		x,
		FUN = function(x) {
			sum(logistic(x = x, ...))
		}
	)
}
