\name{mlogistics}
\alias{mlogistics}
\title{mlogistics}
\description{Create multiple logistic functions given a set of parameters}

\usage{
	mlogistics(x, a, b, D)
}
\arguments{
	\item{x}{A numeric value or vector of x}
	\item{a}{A numeric value or vector of a}
	\item{b}{A numeric value or vector of b}
	\item{D}{A numeric value or vector of D}
}

\value{
	A data.frame with length(x) * length(a) rows and 3 columns of i, x, and
	y. 
}


\author{smak}

\examples{

mlogistic(
	x = seq(-5, 5, 0.001),
	b = c(-2, -1, 0.5, 1, 2.2),
	a = c(0.7, 1.2, 1.5, 0.6, 1),
	D = 1
)

}
