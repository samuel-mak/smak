rename <- function(df, old = names(df), new = names(df)){
	if(length(old) != length(new)) stop("Inconsistent vector lengths")
  names(df)[match(old,names(df))] <- new
	return(df)
}
