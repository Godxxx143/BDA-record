# 1. Create a data frame
employees <- data.frame(
  Name = c("Arun", "Priya", "Karthik", "Divya", "Rahul"),
  Salary = c(25000, 32000, 28000, 45000, 38000)
)

cat("Original Data Frame:\n")
print(employees)

# 2. Define a user-defined function (UDF) to increase salary by a percentage
increase_salary <- function(salary, percent) {
  new_salary <- salary + (salary * percent / 100)
  return(new_salary)
}

# 3. Apply the UDF to transform the Salary column (10% increment)
employees$New_Salary <- increase_salary(employees$Salary, 10)

# 4. Define another UDF to classify the salary
salary_category <- function(s) {
  if (s >= 40000) {
    return("High")
  } else if (s >= 30000) {
    return("Medium")
  } else {
    return("Low")
  }
}

# 5. Apply the UDF to every element of New_Salary using sapply()
employees$Category <- sapply(employees$New_Salary, salary_category)

cat("\nData Frame after applying the UDFs:\n")
print(employees)






----------
OUTPUT
Original Data Frame:
     Name Salary
1    Arun  25000
2   Priya  32000
3 Karthik  28000
4   Divya  45000
5   Rahul  38000

Data Frame after applying the UDFs:
     Name Salary New_Salary Category
1    Arun  25000      27500      Low
2   Priya  32000      35200   Medium
3 Karthik  28000      30800   Medium
4   Divya  45000      49500     High
5   Rahul  38000      41800     High

