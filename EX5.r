# 1. Create a numeric vector
my_vector <- c(5, 12, 8, 15, 3, 20, 9, 11)

# 2. Print the original vector to the console
cat("Original Vector:\n")
print(my_vector)

# 3. Use logical indexing to filter for values greater than 10
filtered_vector <- my_vector[my_vector > 10]

# 4. Print the resulting filtered vector
cat("\nFiltered Vector (values > 10):\n")
print(filtered_vector)



OUTPUT:
Original Vector:
[1]  5 12  8 15  3 20  9 11

Filtered Vector (values > 10):
[1] 12 15 20 11
