mlogistic <- function(x, a, b, D) {

	params <- list(a = a, b = b, D = D)

	# Check vector lengths
	lengths <- sapply(params, length)
	max_length <- max(lengths)
	if (!all(lengths %in% c(1, max_length))) {
		stop("the a, b, and D vectors can only be of length 1 or length > 1 and is fixed across those with length > 1")
	}

	params <- lapply(
		params,
		FUN = function(param) {
			if (length(param) == 1) {
				rep(param, max_length)
			} else {
				param
			}
		}
	)

	y <- lapply(
		1:max_length,
		FUN = function(e) {
			y <- logistic(
				x = x,
				a = params$a[e],
				b = params$b[e],
				D = params$D[e]
			)

			y <- data.frame(
				e = e,
				x = x,
				y = y
			)

			return(y)
		}
	)

	y <- do.call(base::rbind, y)

	return(y)
}
