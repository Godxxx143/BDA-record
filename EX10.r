# Install jsonlite package if not already installed
if (!requireNamespace("jsonlite", quietly = TRUE)) {
  install.packages("jsonlite")
}
library(jsonlite)

# Create a sample JSON file
json_text <- '{
  "student": {"id": 101, "name": "Arun", "course": "BCA"},
  "marks": [
    {"subject": "Big Data Analytics", "score": 88},
    {"subject": "Python", "score": 92},
    {"subject": "Web Technology", "score": 85}
  ],
  "passed": true
}'

writeLines(json_text, "student_data.json")

# Read data from the JSON file
data <- fromJSON("student_data.json")

# Display the structure of the JSON data
cat("Structure of the JSON data:\n")
str(data)

# Display the names of the top-level elements
cat("\nTop-level elements:\n")
print(names(data))
# Display the marks records (converted to a data frame)
cat("\nMarks records:\n")
print(data$marks)











OUTPUT :
Structure of the JSON data:
List of 3
 $ student:List of 3
  ..$ id    : int 101
  ..$ name  : chr "Arun"
  ..$ course: chr "BCA"
 $ marks  :'data.frame': 3 obs. of 2 variables:
  ..$ subject: chr [1:3] "Big Data Analytics" "Python" "Web Technology"
  ..$ score  : int [1:3] 88 92 85
 $ passed : logi TRUE

Top-level elements:
[1] "student" "marks"   "passed"

Marks records:
             subject score
1 Big Data Analytics    88
2             Python    92
3     Web Technology    85

