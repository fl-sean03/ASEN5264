# ASEN 5264 - Decision Making under Uncertainty
# Homework 1: Probabilistic Models
# Question 4 - Auto-graded Programming

using DMUStudent.HW1

#-------------
# Problem 4: Elementwise Maximum of Matrix-Vector Products
#-------------
# Task: Write a function that:
#   1. Takes a matrix `a` and a vector of vectors `bs`
#   2. Multiplies each vector in `bs` by `a`
#   3. Returns the elementwise maximum of all resulting vectors
#
# Requirements:
#   - Must be type-stable (return same element type as matrix `a`)
#   - Must work with any numeric element type
#
# Example:
#   a = [2 0; 0 1], bs = [[1, 2], [2, 1]]
#   After multiplication: [2, 2] and [4, 1]
#   Elementwise max: [4, 2]

function f(a, bs)
    # TODO: Implement your solution here
    # Hint: You need to:
    #   1. Multiply each vector in bs by matrix a
    #   2. Find the elementwise maximum across all results
    #   3. Ensure type stability (return type matches element type of a)

    # Initialize (fill) smallest possible values (typemin) of the appropriate type (eltype(a)), with correct size (size(a, 1))
    result = fill(typemin(eltype(a)), size(a, 1))

    #simple for loop
    for b in bs
        product = a * b
        result = max.(result, product)
    end
    return result   

end

#-------------
# Testing
#-------------

# Test case from the assignment
a = [2.0 0.0; 0.0 1.0]
bs = [[1.0, 2.0], [2.0, 1.0]]

println("Test case:")
println("  a = ", a)
println("  bs = ", bs)
println("  f(a, bs) = ", f(a, bs))
println("  Expected: [4.0, 2.0]")

# Additional test case from starter code
a2 = [1.0 2.0; 3.0 4.0]
bs2 = [[1.0, 2.0], [3.0, 4.0]]
println("\nAdditional test:")
println("  a2 = ", a2)
println("  bs2 = ", bs2)
println("  f(a2, bs2) = ", f(a2, bs2))

#-------------
# Submission
#-------------
# Uncomment when ready to generate submission JSON:
HW1.evaluate(f, "sean.florez@colorado.edu")
