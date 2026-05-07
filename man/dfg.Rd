\name{dfg}

\alias{dfg}

\title{dfg}

\description{Generate a density function with x as its only parameter}

\usage{
	dfg(d)
}


\arguments{
	\item{d}{
		An object that gives sufficient information for a specific
		density function with x as its only variable to be constructed
		(e.g. objects of class "density" as defined in stats)
	}
}


\value{
	An object of class "closure" with x as its only parameter
}

\details{
	Defined as an S3 generic.
}

\author{smak}

\examples{

set.seed(9733)

# Generate data
d <- rnorm(100, 1, 2)

# Define the evaluation points
x <- seq(-2, 2, 0.01)

d <- epan_kde(
	x = x,
	d = d,
	bc = F
)

f <- dfg(d)

y <- f(x = x)

plot(x, y)
}
