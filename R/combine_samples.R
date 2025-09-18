combine_samples <- function(m, v, n){
	# Input checks
	if(any(is.na(c(m, v, n)))) stop("NAs are not allowed")
	input_length <- sapply(list(m, v, n), length)
	if(length(unique(input_length)) > 1) stop("Input lengths are different")
	
	# Main
	N <- sum(n)
	m_combined <- sum((n/N)*m)
	w_v <- (n - 1)/(N - 1)
	w_m <- n/(N - 1)
	v_combined <- sum((w_v*v + w_m*((m - m_combined)^2)))
	sd_combined <- sqrt(v_combined)

	# Return
	combined_sample <- setNames(
		c(m_combined, v_combined, sd_combined),
		c("mean", "var", "sd")
	)

	return(combined_sample)
}
