# ============================================================================
# Julia Tutorial for ASEN 5264 - Decision Making under Uncertainty
# ============================================================================
# Walk through this file using Shift+Enter to run each section.
# Take your time - modify things and experiment!
# ============================================================================

# ----------------------------------------------------------------------------
# SECTION 1: Basic Syntax & Variables
# ----------------------------------------------------------------------------

# Variables - no need to declare types (but you can)
x = 10
y = 3.14
name = "Julia"

# Print things
println("Hello, $(name)!")        # String interpolation with $()
println("x = $x, y = $y")

# Basic math
result = x + y * 2
println("x + y * 2 = $result")    # Note: standard order of operations

# ----------------------------------------------------------------------------
# SECTION 2: Types
# ----------------------------------------------------------------------------

# Julia is dynamically typed but types matter for performance
typeof(10)        # Int64
typeof(3.14)      # Float64
typeof("hello")   # String
typeof(true)      # Bool

# You can specify types (useful for performance)
typed_int::Int64 = 5
typed_float::Float64 = 5.0

# Type conversion
Int(3.0)          # Convert float to int (must be whole number)
Float64(3)        # Convert int to float
string(42)        # Convert number to string

# ----------------------------------------------------------------------------
# SECTION 3: Arrays (IMPORTANT for this course!)
# ----------------------------------------------------------------------------

# 1D Array (Vector)
v = [1, 2, 3, 4, 5]
println("Vector: $v")
println("Length: $(length(v))")
println("First element: $(v[1])")   # Julia is 1-indexed!
println("Last element: $(v[end])")  # 'end' keyword is handy

# Creating arrays
zeros(5)              # [0.0, 0.0, 0.0, 0.0, 0.0]
ones(3)               # [1.0, 1.0, 1.0]
fill(7, 4)            # [7, 7, 7, 7]
collect(1:5)          # [1, 2, 3, 4, 5]
collect(1:2:10)       # [1, 3, 5, 7, 9] - start:step:stop

# Array comprehensions (very powerful!)
squares = [x^2 for x in 1:5]
println("Squares: $squares")

evens = [x for x in 1:10 if x % 2 == 0]
println("Evens: $evens")

# ----------------------------------------------------------------------------
# SECTION 4: Matrices (2D Arrays)
# ----------------------------------------------------------------------------

# Create a matrix
A = [1 2 3;
     4 5 6]           # 2x3 matrix (semicolons separate rows)
println("Matrix A:")
display(A)

# Or equivalently
B = [1 2 3; 4 5 6]

# Matrix properties
size(A)               # (2, 3)
size(A, 1)            # 2 (rows)
size(A, 2)            # 3 (columns)

# Accessing elements
A[1, 2]               # Row 1, Column 2 → 2
A[2, :]               # Entire row 2 → [4, 5, 6]
A[:, 1]               # Entire column 1 → [1, 4]

# Special matrices
zeros(2, 3)           # 2x3 matrix of zeros
ones(2, 2)            # 2x2 matrix of ones
println("I")                     # Identity (use with LinearAlgebra)

using LinearAlgebra
Matrix(1.0I, 3, 3)    # 3x3 identity matrix

# ----------------------------------------------------------------------------
# SECTION 5: Matrix & Vector Operations (CRITICAL for HW1!)
# ----------------------------------------------------------------------------

# Matrix-vector multiplication
M = [2.0 0.0;
     0.0 1.0]
v = [3.0, 4.0]

result = M * v        # Matrix times vector
println("M * v = $result")   # [6.0, 4.0]

# Element-wise operations use the dot (.)
a = [1, 2, 3]
b = [4, 5, 6]

a .+ b                # Element-wise addition: [5, 7, 9]
a .* b                # Element-wise multiplication: [4, 10, 18]
a .^ 2                # Element-wise power: [1, 4, 9]

# This is called "broadcasting" - very important in Julia!

# ----------------------------------------------------------------------------
# SECTION 6: Finding Maximum (USEFUL for HW1!)
# ----------------------------------------------------------------------------

v = [3, 1, 4, 1, 5, 9, 2, 6]

maximum(v)            # Returns 9 (the max value)
argmax(v)             # Returns 6 (the index of max value)

# Element-wise maximum of two vectors
a = [1, 5, 3]
b = [4, 2, 6]
max.(a, b)            # [4, 5, 6] - element-wise max!

# You can chain this for multiple vectors
c = [2, 8, 1]
max.(max.(a, b), c)   # [4, 8, 6]

# Or use reduce for a collection
vectors = [[1, 5, 3], [4, 2, 6], [2, 8, 1]]
reduce((x, y) -> max.(x, y), vectors)   # [4, 8, 6]

# ----------------------------------------------------------------------------
# SECTION 7: Functions
# ----------------------------------------------------------------------------

# Basic function
function greet(name)
    return "Hello, $name!"
end
println(greet("World"))

# Short form for simple functions
square(x) = x^2
println("5 squared = $(square(5))")

# Multiple return values
function minmax(arr)
    return minimum(arr), maximum(arr)
end
lo, hi = minmax([3, 1, 4, 1, 5])
println("Min: $lo, Max: $hi")

# Anonymous functions (lambdas)
double = x -> x * 2
println("double(7) = $(double(7))")

# Useful with map
map(x -> x^2, [1, 2, 3, 4])    # [1, 4, 9, 16]

# ----------------------------------------------------------------------------
# SECTION 8: Control Flow
# ----------------------------------------------------------------------------

# If-else
x = 5
if x > 0
    println("Positive")
elseif x < 0
    println("Negative")
else
    println("Zero")
end

# Ternary operator
sign = x >= 0 ? "non-negative" : "negative"

# For loops
for i in 1:5
    println("i = $i")
end

# Looping over arrays
fruits = ["apple", "banana", "cherry"]
for fruit in fruits
    println(fruit)
end

# With index
for (i, fruit) in enumerate(fruits)
    println("$i: $fruit")
end

# While loop
count = 0
while count < 3
    count += 1
    println("Count: $count")
end

# ----------------------------------------------------------------------------
# SECTION 9: Vector of Vectors (IMPORTANT for HW1!)
# ----------------------------------------------------------------------------

# This is what `bs` is in HW1 - a vector containing vectors
bs = [[1.0, 2.0], [3.0, 4.0], [5.0, 6.0]]

println("bs has $(length(bs)) vectors")
println("First vector: $(bs[1])")
println("Second element of first vector: $(bs[1][2])")

# Iterating over vector of vectors
for (i, vec) in enumerate(bs)
    println("Vector $i: $vec")
end

# Applying a matrix to each vector
M = [1.0 0.0; 0.0 2.0]
results = [M * b for b in bs]    # List comprehension!
println("After multiplication:")
for r in results
    println("  $r")
end

# ----------------------------------------------------------------------------
# SECTION 10: Type Stability (IMPORTANT for full credit on HW1!)
# ----------------------------------------------------------------------------

# Type-stable: output type is predictable from input types
function good_sum(arr)
    total = zero(eltype(arr))    # Initialize with correct type!
    for x in arr
        total += x
    end
    return total
end

# Type-unstable: output type varies unpredictably
function bad_sum(arr)
    total = 0    # This is Int64, but arr might be Float64!
    for x in arr
        total += x
    end
    return total
end

# Test both
int_arr = [1, 2, 3]
float_arr = [1.0, 2.0, 3.0]

println("good_sum([1,2,3]): $(good_sum(int_arr)) ($(typeof(good_sum(int_arr))))")
println("good_sum([1.0,2.0,3.0]): $(good_sum(float_arr)) ($(typeof(good_sum(float_arr))))")

# Use @code_warntype to check type stability (advanced)
# @code_warntype good_sum(float_arr)

# Key functions for type stability:
# - zero(T) or zero(x): zero of type T or same type as x
# - one(T) or one(x): one of type T or same type as x
# - eltype(arr): element type of array
# - similar(arr): create uninitialized array of same type/size

# ----------------------------------------------------------------------------
# SECTION 10b: Type Stability for HW1 (DETAILED EXAMPLES)
# ----------------------------------------------------------------------------

# Let's look at HW1 specifically. You need to:
#   1. Multiply matrix `a` by each vector in `bs`
#   2. Return the elementwise maximum
#   3. BE TYPE-STABLE (output type matches input matrix element type)

# Setup for our examples
a_float = [2.0 0.0; 0.0 1.0]      # Float64 matrix
a_int = [2 0; 0 1]                 # Int64 matrix
bs_test = [[1.0, 2.0], [2.0, 1.0]]

# -------------------------
# BAD Example 1: Hardcoded Float64 (Score: 0.5)
# -------------------------
function f_bad_hardcoded(a, bs)
    # PROBLEM: zeros() always creates Float64!
    result = zeros(size(a, 1))     # Always Vector{Float64}
    for b in bs
        result = max.(result, a * b)
    end
    return result
end

# This gives WRONG TYPE when input is Int64:
println("=== BAD: Hardcoded Float64 ===")
println("Input: Int64 matrix")
println("Output type: $(typeof(f_bad_hardcoded(a_int, bs_test)))")
println("Expected type: Vector{Int64}")
println("Result: WRONG TYPE → Score 0.5")
println()

# -------------------------
# BAD Example 2: Type Unstable initialization (Score: 0.9)
# -------------------------
function f_bad_unstable(a, bs)
    # PROBLEM: Starts with Int, might become Float during loop
    result = zeros(Int, size(a, 1))   # Starts as Int64
    for b in bs
        product = a * b                # Could be Float64!
        result = max.(result, product) # Type might change!
    end
    return result
end

# Julia can't predict the output type at compile time
println("=== BAD: Type Unstable ===")
println("Problem: result starts as Int but a*b might be Float")
println("Julia can't predict output type → slower code")
println("Result: Type unstable → Score 0.9")
println()

# -------------------------
# GOOD Example 1: Use first computation (Score: 1.0)
# -------------------------
function f_good_first(a, bs)
    # GOOD: result inherits type from a * bs[1]
    result = a * bs[1]              # Type comes from matrix multiplication
    for i in 2:length(bs)
        result = max.(result, a * bs[i])
    end
    return result
end

println("=== GOOD: Initialize from first computation ===")
println("Float64 input → $(typeof(f_good_first(a_float, bs_test)))")
println("Int64 input → $(typeof(f_good_first(a_int, bs_test)))")
println("Result: Correct types → Score 1.0")
println()

# -------------------------
# GOOD Example 2: Use typemin (Your solution!) (Score: 1.0)
# -------------------------
function f_good_typemin(a, bs)
    # GOOD: eltype(a) gets the element type of matrix a
    # typemin gives smallest value of that type (-Inf for Float64)
    # fill creates a vector of that type
    result = fill(typemin(eltype(a)), size(a, 1))
    for b in bs
        result = max.(result, a * b)
    end
    return result
end

println("=== GOOD: Use typemin with eltype ===")
println("Float64 input → $(typeof(f_good_typemin(a_float, bs_test)))")
println("Int64 input → $(typeof(f_good_typemin(a_int, bs_test)))")
println("Result: Correct types → Score 1.0")
println()

# -------------------------
# GOOD Example 3: Use similar() (Score: 1.0)
# -------------------------
function f_good_similar(a, bs)
    # GOOD: similar() creates array with same element type
    # We get a column vector from a * bs[1], similar makes same type
    first_product = a * bs[1]
    result = similar(first_product)  # Same type, uninitialized
    fill!(result, typemin(eltype(a))) # Fill with minimum
    for b in bs
        result = max.(result, a * b)
    end
    return result
end

println("=== GOOD: Use similar() ===")
println("Float64 input → $(typeof(f_good_similar(a_float, bs_test)))")
println("Int64 input → $(typeof(f_good_similar(a_int, bs_test)))")
println("Result: Correct types → Score 1.0")
println()

# -------------------------
# Summary: Type Stability Patterns
# -------------------------
#=
FOR HW1, these patterns guarantee type stability:

1. Initialize from first computation:
   result = a * bs[1]

2. Use eltype() + fill():
   result = fill(typemin(eltype(a)), size(a, 1))

3. Use similar():
   result = similar(a * bs[1])

AVOID these patterns:
   zeros(n)           # Always Float64
   ones(n)            # Always Float64
   zeros(Int, n)      # Always Int64 (ignores input type)
   []                 # Type unclear

KEY INSIGHT: Let the TYPE FLOW from the inputs!
=#

# ----------------------------------------------------------------------------
# SECTION 11: Useful Patterns for HW1
# ----------------------------------------------------------------------------

# Pattern 1: Initialize result with first computation, then update
function elementwise_max_v1(M, bs)
    result = M * bs[1]              # Start with first result
    for i in 2:length(bs)
        result = max.(result, M * bs[i])
    end
    return result
end

# Pattern 2: Using reduce (more elegant)
function elementwise_max_v2(M, bs)
    products = [M * b for b in bs]  # Compute all products
    return reduce((x, y) -> max.(x, y), products)
end

# Test them
M = [2.0 0.0; 0.0 1.0]
bs = [[1.0, 2.0], [2.0, 1.0]]

println("\nHW1-like example:")
println("Matrix M = ")
display(M)
println("Vectors bs = $bs")
println("elementwise_max_v1: $(elementwise_max_v1(M, bs))")
println("elementwise_max_v2: $(elementwise_max_v2(M, bs))")
println("Expected: [4.0, 2.0]")

# ----------------------------------------------------------------------------
# SECTION 12: Quick Reference
# ----------------------------------------------------------------------------
#=
ARRAYS:
    [1, 2, 3]           - Vector
    [1 2; 3 4]          - Matrix
    zeros(n), ones(n)   - Create arrays
    length(v)           - Length
    size(M)             - Dimensions
    v[1], v[end]        - Indexing (1-based!)
    M[i, j]             - Matrix element
    M[i, :]             - Row i
    M[:, j]             - Column j

OPERATIONS:
    A * B               - Matrix multiplication
    A .* B              - Element-wise multiplication
    max.(A, B)          - Element-wise maximum
    A'                  - Transpose

USEFUL FUNCTIONS:
    maximum(v)          - Max value
    minimum(v)          - Min value
    sum(v)              - Sum
    map(f, v)           - Apply f to each element
    reduce(f, v)        - Reduce with binary function f
    eltype(v)           - Element type
    similar(v)          - Uninitialized array of same type

LOOPS:
    for i in 1:n ... end
    for x in collection ... end
    for (i, x) in enumerate(collection) ... end
    while condition ... end

COMPREHENSIONS:
    [f(x) for x in collection]
    [f(x) for x in collection if condition]
=#

println("\n" * "="^60)
println("Tutorial complete! Now try implementing hw1_code.jl")
println("="^60)
