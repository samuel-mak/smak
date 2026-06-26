\name{stocking_lord}
\alias{stocking_lord}
\title{stocking_lord}
\description{Estimates Stocking-Lord A and B scaling coefficients}

\usage{
	stocking_lord(
		bx,
		ax,
		Dx,
		by,
		ay,
		Dy,
		x, 
		w = 1,
		par = els(bx, by),
		method = "BFGS",
		hessian = TRUE,
		...
	)
}
\arguments{
	\item{bx}{
		A numeric vector for the difficulty parameter $b$ of
		common items in calibration $x$
	}
	\item{ax}{
		A numeric vector for the discrimination parameter $a$ of
		common items in calibration $x$
	}
	\item{Dx}{
		A numeric value or vector for the (logit/probit) scaling
		constant $D$ for common items in calibration $x$
	}
	\item{by}{
		A numeric vector for the difficulty parameter $b$ of
		common items in calibration $y$
	}
	\item{ay}{
		A numeric vector for the discrimination parameter $a$ of
		common items in calibration $y$
	}
	\item{Dy}{
		A numeric value or vector for the (logit/probit) scaling
		constant $D$ for common items in calibration $y$
	}
	\item{x}{
		A numeric vector for the evaluation points for minimisation.
		seq(-3, 3, 0.25) is recommended as it aligns with STUIRT.
	}
	\item{w}{
		Weights to be applied to the evaluation points `x`. For vanilla
		Stocking-Lord, uniform weights `w = 1` are used.
	}
	\item{par}{
		A numeric vector of length 2 with the 1st and 2nd values for
		the initial values of A and B for the optimization respectively.
	}
	\item{method}{
		Optimisation method. See `optim` for options and details.
		Defaults to "BFGS".
	}
	\item{hessian}{
		Logical. Specifies if the hessian should be returned.
	}
}

\value{
	An `optim` object
}

\author{smak}

\examples{

options(width = 150)

# Set simulation parameters
# Number of pairs of Stocking-Lord population coefficients (theta)
I <- 10
# Number of parameter sets
J <- 100
# Number of items in a parameter set
n <- 50

# Functions
z_to_r <- function(z)
{
	(exp(2 * z) - 1) / (exp(2 * z) + 1)
}

r_to_a <- function(r)
{
	r / sqrt(1 - r^2)
}

# Simulate data
set.seed(777)

# Define A and B
A <- exp(runif(n = I, min = -5, max = 3))
B <- runif(n = I, min = -5, 5)
theta <- list(A = A, B = B)

# theta set i
simF <- function(i)
{

	b <- theta$B[i]
	a <- theta$A[i]

	a_est <- c()
	b_est <- c()
	a_error <- c()
	b_error <- c()

	# Param set j
	for (j in 1:J) {
		# Generate bx
		bx <- rnorm(n = n, mean = 0, sd = 2)
		
		# Generate ax
		ax <- rnorm(n = n, mean = 1, sd = 1)
		ax <- z_to_r(ax)
		ax <- r_to_a(ax)
		
		# Generate by
		by <- (bx - b) / a
		
		# Generate ay
		ay <- a * ax
		
		# Estimate A and B
		results <- stocking_lord(
			bx = bx,
			ax = ax,
			Dx = 1,
			by = by,
			ay = ay,
			Dy = 1,
			x = seq(-3, 3, 0.25),
			w = 1
		)
		a_est[j] <- a_est_j <- log(results$par[1])
		b_est[j] <- b_est_j <- results$par[2]
		
		a_error[j] <- a_est_j - log(a)
		b_error[j] <- b_est_j - b
	}

	result_i <- list(a_est = a_est, b_est = b_est, a_error = a_error,
		b_error = b_error)

	return(result_i)
}

sim_result <- lapply(
	1:I,
	FUN = function(i)
	{
		sim_result_i <- simF(i)

		theta_i <- c(theta$A[i], theta$B[i])
		theta_i <- setNames(theta_i, nm = c("a", "b"))

		mce <- sapply(sim_result_i, mean)
		mce <- setNames(mce, c("a_mce", "b_mce", "a_mcb", "b_mcb"))

		mcv <- sapply(sim_result_i, var)
		mcv <- setNames(mcv, c("a_mcev", "b_mcev", "a_mcbv", "b_mcbv"))

		mc_result_i <- c(mce, mcv)
		mc_result_i <- mc_result_i[c("a_mce", "a_mcev", "a_mcb",
			"a_mcbv", "b_mce", "b_mcev", "b_mcb", "b_mcbv")]
		mc_result_i <- append(mc_result_i, theta_i, after = 0)
		mc_result_i[c("a_mce", "a_mcb")] <- exp(mc_result_i[c("a_mce", "a_mcb")])

		return(mc_result_i)
	}
)

sim_result <- do.call(base::rbind, sim_result)

# a - true a value
# b - true b value
# a_mce - Monte Carlo estimate of a
# a_mcev - Monte Carlo variance of estimates of a
# a_mcb - Monte Carlo estimate of bias of estimates of a
# a_mcbv - Monte Carlo variance of estimates of bias of estimates of a
# b_mce - Monte Carlo estimate of b
# b_mcev - Monte Carlo variance of estimates of b
# b_mcb - Monte Carlo estimate of bias of estimates of b
# b_mcbv - Monte Carlo variance of estimates of bias of estimates of b

sim_result
}


