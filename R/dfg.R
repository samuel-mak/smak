# Density function generator
# Defined as an S3 generic
dfg <- function(d)
{
	UseMethod("dfg")
}



dfg.epan_kde <- function(d)
{
	force(d)
	x <- function(x)
	{
		x <- epan_kde(
			x = x,
			d = d$d,
			b = d$b,
			w = d$w,
			bc = FALSE
		)
		y <- x$y
		return(y)
	}
	return(x)
}
