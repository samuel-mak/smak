\name{overlap}
\alias{overlap}
\title{overlap}
\description{
	Estimates the area of the overlap of one or more boundary-corrected
	Epanechnikov kernel density functions
}

\usage{
	overlap(...)
}
\arguments{
	\item{...}{
		A list of numeric vector for the variables for which the
		Epanechnikov kernel density functions are estimated
	}
}

\value{
	An object returned by stats::integrate
}

\author{smak}

\examples{
set.seed(7092)

# Generate data
d1 <- rnorm(100, 1, 2)
d2 <- rnorm(100, -1, 2)

x <- overlap(d1, d2)

x
}
