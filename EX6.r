# Define a function that creates a lazy expression
lazy_computation <- function(expr) {
  expression_to_run <- substitute(expr)
  environment_to_run <- parent.frame()
  
  # Return a closure that evaluates the expression when called
  function() {
    eval(expression_to_run, envir = environment_to_run)
  }
}

# Example of a heavy computation
heavy_calc <- function() {
  cat("Performing heavy calculation...\n")
  Sys.sleep(2)  # Simulate a time-consuming task
  return(sum(1:10000))
}

# Create a lazy variable (heavy_calc does not run yet)
lazy_val <- lazy_computation(heavy_calc())
cat("The lazy variable has been defined, but the computation has not run yet.\n")

# Explicitly call the returned function to force computation
result <- lazy_val()
cat("The computation is now complete. The result is:", result, "\n")




OUTPUT
The lazy variable has been defined, but the computation has not run yet.
Performing heavy calculation...
The computation is now complete. The result is: 50005000

