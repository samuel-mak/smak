els <- function(
	x,
	y,
	lf = function(x) mean(x, na.rm = TRUE),
	sf = function(x) sd(x, na.rm = TRUE))
{
	lx <- lf(x)
	ly <- lf(y)
	sx <- sf(x)
	sy <- sf(y)

	A <- sx / sy
	B <- lx - (A * ly)

	output <- c(A = A, B = B)

	return(output)
}
