\name{combine_samples}
\alias{combine_samples}
\title{combine_samples}
\description{Calcuate the sample mean and variance of the combined sample given the means, variances and size of a set of samples to be combined}

\usage{
	combine_samples(m, v, n)
}
\arguments{
	\item{m}{A numeric vector of sample means of the samples to be combined}
	\item{v}{A numeric vector of sample variances of the samples to be combined}
	\item{n}{A numeric vector of sample size of the samples to be combined}
}

\value{
	A named vector of length 3 for the mean, variance, and sd in order
}

\author{smak}

\examples{
combined_sample <- combine_samples(
	m = c(-0.3935207, -0.1452397, -0.2178896, -0.1962747), 
	v = c(0.8255719, 0.7705743, 0.7532809, 0.7464852), 
	n = c(4509, 3086, 4321, 4091)
)

combined_sample

combined_sample["var"]

}
