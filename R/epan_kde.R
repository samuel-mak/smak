epan_kde <- function(x, d, b = NULL, w = 1 / length(d), bc = T)
{
	if (anyNA(d)) stop("d cannot have NAs")

	if (is.null(b)) {
		den <- density(d, kernel = "epanechnikov")
		b <- den$bw
	}

	nd <- length(d)
	nb <- length(b)
	nw <- length(w)
	nx <- length(x)

	d_idx <- order(d)
	d <- d[d_idx]
	dmin <- d[1]
	dmax <- d[nd]

	constant_b <- nb == 1 & nb < nd & nb != nd
	constant_w <- nw == 1 & nw < nd & nw != nd

	if (constant_b) {
		if (bc) {
			b <- rep(b, nd)
			constant_b <- !constant_b
			binc <- 1
		} else {
			binc <- 0
		}
	} else {
		b <- b[d_idx]
		binc <- 1
	}

	if (constant_w) {
		winc <- 0
	} else {
		w <- w[d_idx]
		winc <- 1
	}



	# Boundary correction
	if (bc) {

		# Adjust lower kernels if necessary
		dismin <- TRUE
		for (i in 1:nd) {
			di <- d[i]
			if (dismin) {
				dnxt <- d[i + 1]
				dismin  <- dnxt == dmin
				if (!dismin) {
					add_adj <- (dnxt - di) / 2
					d[1:i] <- d[1:i] + add_adj
					b[1:i] <- d[1:i] - dmin
				}
			} else {
				bi <- b[i]
				ki_offending <- (di - bi) < dmin
				if (ki_offending) {
					b[i] <- di - dmin
				} else break
			}
		}

		# Adjust upper kernels if necessary
		dismax <- TRUE
		for (i in nd:1) {
			di <- d[i]
			if (dismax) {
				dnxt <- d[i - 1]
				dismax  <- dnxt == dmax
				if (!dismax) {
					add_adj <- (di - dnxt) / 2
					d[nd:i] <- d[nd:i] - add_adj
					b[nd:i] <- dmax - d[nd:i]
				}
			} else {
				bi <- b[i]
				ki_offending <- (di + bi) > dmax
				if (ki_offending) {
					b[i] <- dmax - di
				} else break
			}
		}
	}



	# Epanechnikov KDE
	y <- rep(0, nx)
	b_idx <- 1
	w_idx <- 1

	d_idx <- 1:nd
	for (i in d_idx) {
		bi <- b[b_idx]
		wi <- w[w_idx]
		u <- (x - d[i]) / bi
		yi <- ifelse(
			abs(u) <= 1,
			(wi / bi) * (3 / 4) * (1 - u^2),
			0
		)
		y <- y + yi
		b_idx <- b_idx + binc
		w_idx <- w_idx + winc
	}

	out <- list(
		d = d,
		b = b,
		w = w,
		x = x,
		y = y
	)
	
	class(out) <- "epan_kde"

	return(out)

}
