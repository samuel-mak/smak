\name{summed_logistic}
\alias{summed_logistic}
\title{summed_logistic}
\description{Summing multiple logistic function evaluations}

\usage{
	summed_logistic(x, ...)
}
\arguments{
	\item{x}{
		x values at which the logistic evaluations are summed
	}
	\item{...}{
		Arguments other than `x` to be passed to `STAR::logistic`
	}
}

\value{
	A vector of the sums
}

\author{smak}

\examples{
	# 3 evaluations with variable a and b and fixed D
	summed_logistic(
		x = seq(-5, 5, 0.1),
		a = c(0.7, 1.2, 1.5),
		b = c(-1, 0.5, 1),
		D = 1
	)
}
