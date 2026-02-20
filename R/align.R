align <- function(x, ...){
  UseMethod("align")
}

align.list <- function(x, pad_with = NA, prepend = F){
  # Checks
  if(length(pad_with) != 1) stop("pad_with should be a vector of length 1")

  # Main
  max_length <- max(sapply(x, length))
  x <- lapply(
    x,
    FUN = function(x){
      x <- if(!prepend){
        append(x, rep(pad_with, max_length - length(x)))
      } else if(prepend){
        append(rep(pad_with, max_length - length(x)), x)
      }
      return(x)
    }
  )
  return(x)
}
