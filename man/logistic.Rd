\name{logistic}
\alias{logistic}
\title{logistic}
\description{The logistic function}
\usage{
	logistic(x, a, b, D = 1)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
	\item{x}{A numeric vector. In IRT, this is the ability.}
	\item{a}{A numeric value. In IRT, this is the discrimination parameter.}
	\item{b}{A numeric value. In IRT, this is the difficulty parameter.}
	\item{D}{A numeric value. In IRT, this is the scaling coefficient.}
}
\details{}
\value{
	A numeric vector of the same length as `x`
}

\author{smak}

\examples{
	x <- rnorm(mean = 0, sd = 1, n = 100)
	logistic(x, a = 1.5, b = 1, D = 1)
}
