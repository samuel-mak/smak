D_TCC <- function(params, x, bx, ax, by, ay, Dx, Dy) {
	A <- params["A"]
	B <- params["B"]

	Tx <- summed_logistic(x = x, b = bx, a = ax, D = Dx)
	Ty <- summed_logistic(x = x, b = (A * by) + B, a = (A * ay), D = Dy)

	D2 <- (Tx - Ty)^2

	mean_D2 <- mean(D2)

	return(mean_D2)
}

stocking_lord <- function(x, bx, ax, Dx, by, ay, Dy, par = c(A = 1, B = 0), ...) {
	optim(
		par = par,
		fn = D_TCC,
		x = x,
		bx = bx,
		ax = ax,
		Dx = Dx,
		by = by,
		ay = ay,
		Dy = Dy,
		...
	)
}
