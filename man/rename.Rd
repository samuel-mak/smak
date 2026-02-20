\name{rename}
\alias{rename}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{rename}
\description{Renames colnames in a specific manner}
\usage{
STAR::rename(df, old = names(df), new = names(df))}

\arguments{
  \item{df}{A `data.frame`}
  \item{old}{A vector of current column names}
  \item{new}{A vector of new column names}
}
\details{
Similar to `dplyr::rename` but with a different API

Do `STAR::rename` as it likely clashes with `dplyr::rename`
}
\value{`data.frame`}
\references{
%% ~put references to the literature/web site here ~
}
\author{smak}

\examples{
# The iris data
head(iris, 5)

# Rename
rename(
  iris,
  old = c("Petal.Length", "Sepal.Length", "Petal.Width", "Sepal.Width"),
  new = letters[1:4]
)
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory (show via RShowDoc("KEYWORDS")):
% \keyword{ ~kwd1 }
% \keyword{ ~kwd2 }
% Use only one keyword per line.
% For non-standard keywords, use \concept instead of \keyword:
% \concept{ ~cpt1 }
% \concept{ ~cpt2 }
% Use only one concept per line.
