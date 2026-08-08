# Title: Triangle Number Calculator using Recursion
# Description: Calculates the sum of all integers from 1 up to k.
# Syllabus: Foundational Logic & Call Stacks (MSc Statistics)

tri_recursion <- function(k) {
  # Defensive Programming: Check if input is a valid positive integer
  if (!is.numeric(k) || k < 0 || k %% 1 != 0) {
    stop("Error: Input must be a positive integer!")
  }
  
  if (k > 0) {
    # Recursive Case: Call the function again with (k - 1)
    result <- k + tri_recursion(k - 1)
    print(result)
    return(result)
  } else {
    # Base Case: Stop the recursion when k hits 0
    result <- 0
    return(result)
  }
}

# Run the function with a value of 6
tri_recursion(6)
