# File: waldCI.R
# Purpose: Base class for Wald Confidence Intervals

setClass("waldCI", representation(
  est = "numeric", 
  se = "numeric", 
  level = "numeric",
  ci_lower = "numeric",
  ci_upper = "numeric"
))

# Define a show method so it prints the confidence interval nicely
setMethod("show", "waldCI", function(object) {
  cat("An object of class \"", class(object)[1], "\"\n", sep="")
  cat("  Estimate: ", object@est, "\n")
  cat("  Std. Error: ", object@se, "\n")
  cat("  Level: ", object@level * 100, "%\n", sep="")
  cat("  Confidence Interval: [", object@ci_lower, ", ", object@ci_upper, "]\n", sep="")
})