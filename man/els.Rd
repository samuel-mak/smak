\name{els}
\alias{els}
\title{els}

\description{
	Equal Location and Scale (els) transformation
}

\usage{
	els(
		x,
		y,
		lf = function(x) mean(x, na.rm = TRUE),
		sf = function(x) sd(x, na.rm = TRUE)
	)
}

\arguments{
	\item{x}{
		A numeric vector for the x variable
	}
	\item{y}{
		A numeric vector for the y variable
	}
	\item{lf}{
		A closure that returns a location value of x and y separately.
		The default is \code{function(x) mean(x, na.rm = TRUE)}.
	}
	\item{sf}{
		A closure that returns a scale value of x and y separately.
		The default is \code{function(x) sd(x, na.rm = TRUE)}.
	}
}

\value{
	A named numeric vector of length 2 for the affine slope (A) and
	intercept (B) coefficient estimates.
}

\details{
	els is for the Equal Location and Scale (ELS) transformation.

	It takes numeric vectors x and y and estimates A and B coefficients in
	the affine transformation x = (A * y) + B such that the location and
	scale of x and y are equal.

	The definitions by which the location and scale of x and y are derived
	can be specified as arguments of class closure for the lf and sf
	parameters, respectively (see the Arguments section for their
	defaults).

	This is primarily used for the equal mean and standard deviation method
	of scale equating of IRT parameters (e.g. Marco, 1977; Haebara, 1981),
	which is also known as the "mean-sigma" method (e.g. Kolen & Brennan,
	2004).
}

\author{
	smak
}

\references{
	Haebara, T. (1980). Equating Logistic Ability Scales by a Weighted
	Least Squares Method. Japanese Psychological Research, 22(3), 144–149.
	https://doi.org/10.4992/psycholres1954.22.144

	Kolen, M. J., & Brennan, R. L. (2014). Test Equating, Scaling, and
	Linking: Methods and Practices. Springer.
	https://doi.org/10.1007/978-1-4939-0317-7

	Marco, G. L. (1977). Item Characteristic Curve Solutions to Three
	Intractable Testing Problems. ETS Research Bulletin Series, 1977(1),
	i–41. https://doi.org/10.1002/j.2333-8504.1977.tb01136.x

	Stocking, M. L., & Lord, F. M. (1983). Developing a Common Metric in
	Item Response Theory. Applied Psychological Measurement, 7(2), 201–210.
	https://doi.org/10.1177/014662168300700208
}

\examples{
set.seed(1350)

# Equal Mean and Standard Deviation method of scale equating of IRT parameters

# Let b be the IRT b parameter values of a set of items I
b <- rnorm(100, 0, 1)

# Let bx and by be the IRT b parameter estimates of I from some calibration on
# sample x and a separate calibration on sample y respectively

# Generate bx
# Assume bx = b + ex where ex is the sampling error of sample x
ex <- rnorm(100, 0, 0.1)
bx <- b + ex

# Generate by
# Assume by = b + ey where ey is the sample error of sample y
ey <- rnorm(100, 0, 0.1)
by <- b + ey

# At this point, the generated bx and by are on the scale of b. However, since
# bx and by are estimates from separate estimation processes on different
# samples, assume their scales differ from the "true" scale by some arbitrary
# affine transformation (e.g. Stocking & Lord, 1983):
# 	t = (Ax * x) + Bx
# 	t = (Ay * y) + By
#		where
#			t is a variable on the scale of b (the "true" scale)
#			x is a variable on the scale of bx
#			y is a variable on the scale of by
#			Ax, Ay, Bx, By are affine transformation coefficients
# Since affine transformations are closed under composition, x and y also
# differ from each other by some arbitrary affine transformation:
#	x = (A * y) + B
# And inversely:
#	y = (x - B) / A
# To simplify the simuation, let bx be on the scale of b, that is, let
# Ax = 1 and Bx = 0, so that there is only one affine transformation (between x
# and y) to consider
# Then by is transformed by the inverse of the affine transformation from the
# scale of x to it's own scale
f <- function(A, B) (by - B) / A

# Choose a random set of A and B to be estimated
A <- exp(rnorm(1, 0, 1))
B <- rnorm(1, 0, 5)

# Inverse affine transformation of by
by <- f(A, B)

# Then A and B can be estimated using els
est <- els(bx, by)

# Get A and B estimates
A_est <- est["A"]
B_est <- est["B"]

results <- data.frame(
	True = c(A, B),
	Estimate = c(A_est, B_est)
)
rownames(results) <- c("A", "B")
results[, "Diff"] <- results$True - results$Estimate

results

# by can be transformed to the scale of bx
# (A_est * by) + B_est

# Alternatively, bx can be transformed to the scale of by
# (bx - B_est) / A_est
}
