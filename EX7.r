# Load the dplyr package
library(dplyr)

# 1. Construct a DataFrame
data <- data.frame(
  Category = c("A", "B", "A", "C", "B", "A", "C", "B"),
  Value1 = c(10, 15, 12, 18, 20, 11, 22, 16),
  Value2 = c(5, 7, 6, 9, 8, 5, 10, 7)
)

print("Original DataFrame:")
print(data)

# 2. Perform grouping and aggregation (sum and mean)
aggregated_data <- data %>%
  group_by(Category) %>%
  summarise(
    Sum_Value1 = sum(Value1),
    Mean_Value2 = mean(Value2)
  )

print("Aggregated DataFrame:")
print(aggregated_data)





-----------
OUTPUT
[1] "Original DataFrame:"
  Category Value1 Value2
1        A     10      5
2        B     15      7
3        A     12      6
4        C     18      9
5        B     20      8
6        A     11      5
7        C     22     10
8        B     16      7

[1] "Aggregated DataFrame:"
# A tibble: 3 x 3
  Category Sum_Value1 Mean_Value2
  <chr>         <dbl>       <dbl>
1 A                33        5.33
2 B                51        7.33
3 C                40        9.50
