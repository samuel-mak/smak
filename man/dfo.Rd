\name{dfo}

\alias{dfo}

\title{dfo}

\description{Estimates the area of one or the overlap of multiple density
	functions}

\usage{
	dfo(..., lower, upper)
}


\arguments{
	\item{...}{
		A list of objects for which a method is defined in dfg
	}
	\item{lower}{
		The lower limit of the integral
	}
	\item{upper}{
		The upper limit of the integral
	}
}


\value{
	An object of class "integrate" defined in stats.
}


\author{smak}

\examples{

set.seed(7092)

# Generate data
x1 <- rnorm(100, -1, 2)
x2 <- rnorm(100, 1, 2)

# Density estimation
d1 <- epan_kde(x = 1, d = x1, bc = F)
d2 <- epan_kde(x = 1, d = x2, bc = F)

dfo(d1, d2, lower = -Inf, upper = Inf)
}
