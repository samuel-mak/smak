# Parallel minimum function generator
# A helper for dfo
pminfg <- function(...)
{
	f <- list(...)
	nf <- length(f)
	x <- function(x)
	{
		y <- list()
		length(y) <- nf
		for (i in 1:nf) {
			fi <- f[[i]]
			y[[i]] <- fi(x)
		}
		y <- do.call(pmin, y)
		return(y)
	}
	return(x)
}



# Density function overlap
dfo <- function(..., lower, upper)
{
	d <- list(...)
	nd <- length(d)
	y <- list()
	length(y) <- nd
	for (i in 1:nd) {
		di <- d[[i]]
		y[[i]] <- dfg(di)
	}
	x <- do.call(pminfg, y)
	x <- integrate(
		f = x,
		lower = lower,
		upper = upper
	)
	return(x)
}
