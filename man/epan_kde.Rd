\name{epan_kde}

\alias{epan_kde}

\title{epan_kde}

\description{Boundary-corrected Epanechnikov kernel density estimation}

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
		A numeric vector for the x variable in the density function
		(i.e. evaluation points)
	}
	\item{d}{
		A numeric vector for the data for which the density function is
		estimated.
	}
	\item{b}{
		Default of NULL for a fixed bandwidth (across d) to be estimated 
		by stats::density with the Epanechnikov kernel or a numeric
		vector either of length 1 for a fixed bandwidth or the same
		length as d for variable bandwidths.
	}
	\item{w}{
		A numeric vector either of length 1 for a fixed weight
		(across d) or the same length as d for variable weights.
		Defaults to an equal and normalising weight of 1 / length(d).
	}
	\item{bc}{
		A logical value. If TRUE, the minimum and maximum of the density 
		function are adjusted to be at the minimum and maximum of d
		respectively.
	}
}


\value{
	An object of S3 class "epan_kde". Objects of S3 class "epan_kde" are a
	named list of numeric vectors. 
	\itemize{
		\item{d}{
			The data ordered ascendingly.
		}
		\item{b}{
			The fixed or variable bandwidths(s). In the case of
			fixed bandwidth, b is of length 1. In the case of
			variable bandwidths, b is linked to the returning d
			(i.e. they are of the same length and the nth bandwidth
			corresponds to the nth returning ordered data point).
		}
		\item{w}{
			The fixed or variable weights and behaves like b as
			described.
		}
		\item{x}{
			The x variable in the density function.
		}
		\item{y}{
			The value of the density function corresponding to x.
		}
	}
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
