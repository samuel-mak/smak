\name{a_to_r}
\alias{a_to_r}
\title{a_to_r}
\description{Converts a IRT parameter in probit to Pearson's correlation}
\usage{
	a_to_r(a)
}
\arguments{
	\item{a}{A numeric vector. IRT a parameter in probit. If you have a in logit, then divide a by the scaling factor first - e.g. 1.702}
}
\details{}
\value{
	A numeric vector of the same length as `a`
}

\author{smak}

\examples{
	a_to_r(a = c(0.88, 1.5))

}
