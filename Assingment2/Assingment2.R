# Question 1A: Loaded Dice

# Create a function to simulate rolling two fair dice
roll_dice <- function(n){
  
  # Create an empty vector to store results
  results <- c()
  
  # Repeat the simulation n times
  for(i in 1:n){
    
    # Randomly roll each die
    dice1 <- sample(c(1,2,3,4,5,6), 1)
    dice2 <- sample(c(1,2,3,4,5,6), 1)
    
    # Add the two dice and store their sum
    results <- c(results, dice1 + dice2)
  }
  
  # Return all simulated sums
  return(results)
}

# Simulate rolling two dice 10000 times
dice_sums <- roll_dice(10000)

# Create a histogram of the distribution
hist(dice_sums,
     xlab="Sum of Two Dice",
     main="Distribution of Two Fair Dice",
     col="lightblue",
     breaks=seq(1.5, 12.5, 1))


# Question 1B: Calculate probabilities

# Probability of rolling exactly 7
prob_equal <- sum(dice_sums == 7) / length(dice_sums)

# Probability of rolling less than 7
prob_less <- sum(dice_sums < 7) / length(dice_sums)

# Probability of rolling more than 7
prob_more <- sum(dice_sums > 7) / length(dice_sums)

# Display the probabilities
print(prob_equal)
print(prob_less)
print(prob_more)


# Question 1C: Winning streak probability

# Calculate the probability of winning all five bets
prob_streak <- prob_less * prob_less * prob_less * prob_equal * prob_equal

# Display the probability
print(prob_streak)

# Convert the probability to a percentage
print(prob_streak * 100)



# Question 2A: Calculating final grades

# Import the student grades
grades <- read.csv("2214_Grades_sim (1).csv")

# View the first few rows
head(grades)

# Create a function to calculate the final grade for one student
final_grade <- function(data, i){
  
  # Calculate the average practical grade
  practical <- sum(data[i, 2:12]) / 11
  
  # Calculate the average assignment grade
  assignment <- sum(data[i, 13:14]) / 2
  
  # Calculate the average peer-grading grade
  peer <- sum(data[i, 15:16]) / 2
  
  # Calculate the weighted project grade
  project <- data[i, 17] * 0.05 +
    data[i, 18] * 0.10 +
    data[i, 19] * 0.425 +
    data[i, 20] * 0.425
  
  # Calculate the weighted final grade
  final <- practical * 0.40 +
    assignment * 0.15 +
    peer * 0.15 +
    project * 0.30
  
  # Return the final grade
  return(final)
}

# Test the function using the first student
print(final_grade(grades, 1))

# Question 2B: Calculate final grades for all students

# Create a new column to store final grades
grades$Final_Grade <- 0

# Loop through each student in the table
for(i in 1:nrow(grades)){
  
  # Calculate and store each student's final grade
  grades$Final_Grade[i] <- final_grade(grades, i)
}

# Display the student IDs and final grades
print(grades[, c("Student", "Final_Grade")])

# Question 2C: Calculate final grades using vectorization

# Calculate the average practical grades
practical <- rowSums(grades[, 2:12]) / 11

# Calculate the average assignment grades
assignment <- rowSums(grades[, 13:14]) / 2

# Calculate the average peer-grading grades
peer <- rowSums(grades[, 15:16]) / 2

# Calculate the weighted project grades
project <- grades[, 17] * 0.05 +
  grades[, 18] * 0.10 +
  grades[, 19] * 0.425 +
  grades[, 20] * 0.425

# Calculate the weighted final grades
grades$Final_Grade_Vector <- practical * 0.40 +
  assignment * 0.15 +
  peer * 0.15 +
  project * 0.30

# Display the results from both methods
print(grades[, c("Student", "Final_Grade", "Final_Grade_Vector")])

# Measure the execution time of the for loop
loop_time <- system.time({
  
  grades$Final_Grade <- 0
  
  for(i in 1:nrow(grades)){
    grades$Final_Grade[i] <- final_grade(grades, i)
  }
})

# Measure the execution time of vectorization
vector_time <- system.time({
  
  practical <- rowSums(grades[, 2:12]) / 11
  
  assignment <- rowSums(grades[, 13:14]) / 2
  
  peer <- rowSums(grades[, 15:16]) / 2
  
  project <- grades[, 17] * 0.05 +
    grades[, 18] * 0.10 +
    grades[, 19] * 0.425 +
    grades[, 20] * 0.425
  
  grades$Final_Grade_Vector <- practical * 0.40 +
    assignment * 0.15 +
    peer * 0.15 +
    project * 0.30
})

# Display the execution times
print(loop_time)
print(vector_time)

# Question 2D: Assign letter grades

# Create a function to convert numerical grades to letter grades
letter_grade <- function(grade){
  
  if(grade >= 93){
    return("A")
  } else if(grade >= 90){
    return("A-")
  } else if(grade >= 87){
    return("B+")
  } else if(grade >= 83){
    return("B")
  } else if(grade >= 80){
    return("B-")
  } else if(grade >= 77){
    return("C+")
  } else if(grade >= 73){
    return("C")
  } else if(grade >= 70){
    return("C-")
  } else if(grade >= 67){
    return("D+")
  } else if(grade >= 63){
    return("D")
  } else if(grade >= 60){
    return("D-")
  } else {
    return("F")
  }
}

# Create a new column for letter grades
grades$Letter_Grade <- ""

# Assign a letter grade to each student
for(i in 1:nrow(grades)){
  grades$Letter_Grade[i] <- letter_grade(grades$Final_Grade[i])
}

# Display the final numerical and letter grades
print(grades[, c("Student", "Final_Grade", "Letter_Grade")])





