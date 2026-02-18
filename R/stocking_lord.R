F <- function(params, bx, ax, by, ay, Dx, Dy, x, w)
{
	A <- params[1] # slope
	B <- params[2] # intercept

	Tx <- summed_logistic(x = x, b = bx, a = ax, D = Dx)
	Ty <- summed_logistic(x = x, b = (A * by) + B, a = ay / A, D = Dy)

	# Squared Differences
	SD <- (Tx - Ty)^2

	# Weighted Sum of Squared Differences
	WSSD <- sum(SD * w)

	return(WSSD)
}

# Exposing arguments for F explicitly as F is an internal function
stocking_lord <- function(bx, ax, Dx, by, ay, Dy, x, w = 1,
	par = c(1, 0), method = "BFGS", hessian = TRUE, ...)
{
	results <- optim(
		par = par,
		fn = F,
		bx = bx,
		ax = ax,
		Dx = Dx,
		by = by,
		ay = ay,
		Dy = Dy,
		x = x,
		w = w,
		...
	)

	return(results)
}
