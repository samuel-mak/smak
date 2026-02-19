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
		par = c(1, 0),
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
		the initial values for A and B respectively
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

# Set simulation parameters
# Number of pairs of Stocking-Lord population coefficients (theta)
I <- 200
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
set.seed(177)

# Define A and B
A <- exp(runif(n = I, min = -5, max = 3))
B <- runif(n = I, min = -5, 5)
theta <- list(A = A, B = B)

# theta set i
simF <- function(i)
{

	b <- theta$B[i]
	a <- theta$A[i]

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
		a_est <- results$par[1]
		b_est <- results$par[2]
		
		# Evaluation
		# Bias
		a_error[j] <- log(a_est) - log(a)
		b_error[j] <- b_est - b
	}

	result_i <- list(a_error = a_error, b_error = b_error)
	return(result_i)
}

sim_result <- lapply(
	1:I,
	FUN = function(i)
	{
		error <- simF(i)
		bias <- setNames(sapply(error, mean), nm = c("A", "B"))
		se2 <- setNames(sapply(error, var), nm = c("A", "B"))
		sim_result <- data.frame(bias = bias, se2 = se2)
		sim_result <- STAR::rownames_as_column(sim_result)
		sim_result[, "A"] <- theta$A[i]
		sim_result[, "B"] <- theta$B[i]
		return(sim_result)
	}
)

sim_result <- do.call(base::rbind, sim_result)
}


