\name{epan_kde}
\alias{epan_kde}
\title{epan_kde}
\description{Boundary-corrected kernel density estimation using the Epanechnikov kernel}

\usage{
	epan_kde(
		x,
		d,
		b = NULL,
		w = 1 / length(d),
		bc = T
	)
}
\arguments{
	\item{x}{
		A numeric vector for the x variable in the Epanechnikov kernel
		density function (can be of length 1)
	}
	\item{d}{
		A numeric vector for the data (can be of length 1) 
	}
	\item{b}{
		Default of NULL for a fixed bandwidth to be estimated by
		\code{density} with the Epanechnikov kernel or a numeric vector
		either of length 1 for a fixed bandwidth or the same length as
		\code{d} for variable bandwidths.
	}
	\item{w}{
		A numeric vector either of length 1 for a fixed weight or the
		same length as \code{d} for variable weights. Defaults to
		an equal and normalising weight of \code{1 / length(d)}.
	}
	\item{bc}{
		A logical value. If TRUE, the boundaries of the kernel density
		function are adjusted to be at the minimum and maximum of
		\code{d}
	}
}

\value{
	A named list of numeric vectors. \code{d} is the data ordered
	ascendingly. \code{b} is the fixed or variable bandwidths(s). In the
	case of fixed bandwidth, \code{b} is of length 1. In the case of
	variable bandwidths, \code{b} is linked to the returning \code{d} (i.e.
	they are of the same length and the nth bandwidth corresponds to the nth
	returning ordered data point). \code{w} is the fixed or variable
	weights and behaves like \code{b} as described. \code{x} is the x
	variable in the Epanechnikov kernel density function. \code{y} is the
	value of the Epanechnikov kernel density function corresponding to x.
}

\author{smak}

\examples{
set.seed(9733)

# Generate data
d <- rnorm(100, 1, 2)

# Define the evaluation points
x <- seq(-2, 2, 0.01)

k <- epan_kde(
	x = x,
	d = d,
	bc = T
)

# Plot the kernel density function over x
plot(k$x, k$y)

}
