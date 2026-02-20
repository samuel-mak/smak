\name{mlogistics}
\alias{mlogistics}
\title{mlogistics}
\description{Multiple logistic function evaluations}

\usage{
	mlogistics(x, a, b, D)
}
\arguments{
	\item{x}{
		A numeric vector of x.
	}
	\item{a}{
		A numeric vector of a. It must be of length 1 (in which case the
		same value is applied across function evaluations) or length n.
	 }
	\item{b}{
		A numeric vector of b. It must be of length 1 (in which case the
		same value is applied across function evaluations) or length n.
	}
	\item{D}{
		A numeric vector of D. It must be of length 1 (in which case the
		same value is applied across function evaluations) or length n.
	}
}

\value{
	A data.frame with length(x) * n rows and 3 columns of e (evaluation), x
	(x values) and y (y values). 
}

\author{smak}

\examples{
	# 3 evaluations with variable a and b and fixed D
	mlogistic(
		x = seq(-5, 5, 0.1),
		a = c(0.7, 1.2, 1.5),
		b = c(-1, 0.5, 1),
		D = 1
	)
	
	# 3 evaluations with variable a and fixed b and D
	mlogistic(
		x = seq(-5, 5, 0.1),
		a = 1,
		b = c(-1, 0.5, 1),
		D = 1
	)
}
