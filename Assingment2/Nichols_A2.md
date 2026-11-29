# Assignment 2: R and HPC

Kaitlyn Nichols  
BIOL 2214

## Question 1: Loaded Dice?

### A. Simulating the Distribution of Two Fair Dice

```r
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
```

**Explanation:**

I started by creating a function called `roll_dice` that simulates rolling two fair dice. The argument `n` determines how many times the simulation will be repeated. I created an empty vector called `results` to store the sum of the two dice after each roll. I then used a for loop to repeat the simulation `n` times. Inside the loop, I used `sample()` to randomly select one number between 1 and 6 for each die. Each number has an equal chance of being selected, which represents two fair dice. I added the two numbers together and used `c()` to add each new sum to the results vector. Once the loop was finished, I used `return()` to return all the simulated sums.

I used the function to simulate 10,000 rolls of two dice and stored the results in `dice_sums`. I then used `hist()` to create a histogram showing the frequency of each possible sum. I used `xlab` to label the x-axis, `main` to give the histogram a title, and `col` to make the bars light blue. I also used `breaks` and `seq()` to create intervals from 1.5 to 12.5 with a width of 1 so that each possible sum had its own bar.

**Results:**

<img width="928" height="662" alt="Screenshot 2026-11-29 at 1 44 31 PM" src="https://github.com/user-attachments/assets/9821365c-762a-41ed-930c-af1b6d134a80" />

The histogram shows that 7 was the most common sum, while 2 and 12 were the least common. This makes sense because there are more possible combinations of two dice that add up to 7 than there are for 2 or 12. The distribution is approximately symmetrical around 7, which is what I would expect when rolling two fair dice.

### B. Calculating Probabilities

```r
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
```

**Explanation:**

I used the simulated results from part A to calculate the probability of rolling exactly 7, less than 7, and more than 7. I used the logical operators `==`, `<`, and `>` to check which values in `dice_sums` met each condition. These comparisons return TRUE or FALSE values. Since TRUE has a value of 1 and FALSE has a value of 0 when used in arithmetic in R, I used `sum()` to count how many rolls met each condition. I then divided each count by `length(dice_sums)`, which represents the total number of simulated rolls (10,000). I stored each probability in a separate variable and used `print()` to display the results.

**Results:**

| Outcome | Probability | Percentage |
|---|---|---|
| Exactly 7 | 0.1652 | 16.52% |
| Less than 7 | 0.4173 | 41.73% |
| More than 7 | 0.4175 | 41.75% |

Based on my simulation, the probability of rolling exactly 7 was 16.52%, the probability of rolling less than 7 was 41.73%, and the probability of rolling more than 7 was 41.75%. The probabilities of rolling less than and more than 7 were very similar, which is what I would expect from two fair dice. All three probabilities also add up to 100%.

### C. Calculating the Winning Streak Probability

```r
# Calculate the probability of winning all five bets
prob_streak <- prob_less * prob_less * prob_less * prob_equal * prob_equal

# Display the probability
print(prob_streak)

# Convert the probability to a percentage
print(prob_streak * 100)
```

**Explanation:**

I used the probabilities calculated in part B to determine the probability of my friend winning all five bets in a row. Since my friend correctly bet that the sum would be less than 7 three times, I multiplied three copies of `prob_less` together. I then multiplied this by two copies of `prob_equal` because my friend correctly bet that the sum would be exactly 7 two times. I multiplied these probabilities together because each roll is independent, meaning that the outcome of one roll does not affect the outcome of the next roll.

I stored the result in `prob_streak` and used `print()` to display the probability. I also multiplied the probability by 100 to express it as a percentage.

**Results:**

- Probability: 0.001983194
- Percentage: 0.1983194%

Based on my simulation, the probability of my friend winning all five bets in a row with fair dice was approximately 0.1983%. This means that the winning streak would be very unlikely to occur by chance. However, this does not necessarily prove that my friend was using loaded dice because the winning streak is still possible with fair dice.



## Question 2: Calculating Final Grades

For this question, I used the grading percentages listed in the course syllabus and the grading scheme provided in the assignment:

- Practicals: 40%
- Assignments: 15%
- Peer Grading: 15%
- Final Project: 30%

The equation provided in the assignment appears to switch the weights for the practicals and final project. I followed the percentages listed in the syllabus.

The final project grade consists of four components:

- Project Topic: 5%
- Project Proposal Presentation: 10%
- Final Report: 42.5%
- Final Presentation: 42.5%

### Part A: Write an R function that calculates the final grade for a single student.

```r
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
```

**Explanation:**

I first used `read.csv()` to import the student grades into a data frame called `grades`. I then used `head()` to view the first few rows and identify which columns contained each grading category.

I created a function called `final_grade()` that takes two arguments, `data` and `i`. The argument `data` represents the data frame containing the grades, while `i` represents the row of the student whose final grade is being calculated.

The function uses indexing to select the grades for each category. I used `sum()` to add the 11 practical grades and divided by 11 to calculate the average. I followed the same process for the two assignment grades and two peer-grading grades.

The project grade was calculated by multiplying each of the four project components by its individual weight and adding them together.

After calculating each category, I multiplied the practical, assignment, peer-grading, and project grades by their respective course weights. I added these weighted values together to calculate the student's final grade out of 100.

The `return()` function returns the calculated final grade. I tested the function using the first student in the data frame.

**Result:**

The final grade for Student 1 was **79.47477%**.

---

### Part B: Use a loop to calculate the final grades for all students and create a new column.

```r
# Create a new column to store final grades
grades$Final_Grade <- 0

# Loop through each student in the table
for(i in 1:nrow(grades)){

    # Calculate and store each student's final grade
    grades$Final_Grade[i] <- final_grade(grades, i)
}

# Display the student IDs and final grades
print(grades[, c("Student", "Final_Grade")])
```

**Explanation:**

I first created a new column called `Final_Grade` in the grades data frame and initialized its values to zero. This created a place to store the calculated final grade for each student.

I used `nrow()` to determine the number of rows in the data frame. Since each row represents one student, the for loop runs once for each of the 16 students.

During each iteration, the loop calls the `final_grade()` function from Part A using the current student's row number. The calculated grade is then stored in the corresponding row of the `Final_Grade` column.

After the loop finished, I used `print()` and column indexing to display the student IDs and their calculated final grades.

**Results:**

| Student | Final Grade (%) |
|---|---:|
| 1 | 79.47477 |
| 2 | 62.73705 |
| 3 | 72.38841 |
| 4 | 85.54977 |
| 5 | 76.25614 |
| 6 | 68.55705 |
| 7 | 93.01114 |
| 8 | 67.40318 |
| 9 | 78.56091 |
| 10 | 89.01250 |
| 11 | 84.56614 |
| 12 | 84.97000 |
| 13 | 73.17068 |
| 14 | 86.46591 |
| 15 | 78.22341 |
| 16 | 84.84364 |

The for loop successfully calculated the final grades for all 16 students and stored them in the new column. Student 7 had the highest final grade of 93.01114%, while Student 2 had the lowest final grade of 62.73705%.

---

### Part C: Use vectorization to calculate final grades and compare execution times.

```r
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
```

**Explanation:**

Instead of using a for loop to calculate each student's grade individually, I used vectorization to perform calculations on all students at once.

I used `rowSums()` to add the grades within each row for the practical, assignment, and peer-grading categories. I divided each sum by the number of grades in that category to calculate the average for each student.

For the project grade, I selected the four project columns and multiplied each column by its corresponding weight. I then added these weighted values together.

Each grading category was multiplied by its overall course weight and added together to calculate the final grades. I stored these results in a new column called `Final_Grade_Vector` so that I could compare them with the grades calculated using the for loop.

**Results:**

| Student | For Loop (%) | Vectorization (%) |
|---|---:|---:|
| 1 | 79.47477 | 79.47477 |
| 2 | 62.73705 | 62.73705 |
| 3 | 72.38841 | 72.38841 |
| 4 | 85.54977 | 85.54977 |
| 5 | 76.25614 | 76.25614 |
| 6 | 68.55705 | 68.55705 |
| 7 | 93.01114 | 93.01114 |
| 8 | 67.40318 | 67.40318 |
| 9 | 78.56091 | 78.56091 |
| 10 | 89.01250 | 89.01250 |
| 11 | 84.56614 | 84.56614 |
| 12 | 84.97000 | 84.97000 |
| 13 | 73.17068 | 73.17068 |
| 14 | 86.46591 | 86.46591 |
| 15 | 78.22341 | 78.22341 |
| 16 | 84.84364 | 84.84364 |

Both methods produced the same final grades for all 16 students to the displayed precision, showing that vectorization can be used to perform the same calculations as the for loop.

#### Comparing Execution Times

```r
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
```

**Explanation:**

I used `system.time()` to measure how long each method took to calculate the final grades. I placed the code for the for loop inside the first `system.time()` command and saved the results as `loop_time`.

I then placed the vectorized calculations inside another `system.time()` command and saved the results as `vector_time`.

Finally, I printed both execution times and compared their elapsed times to determine which method was faster.

**Execution Time Results:**

| Method | User Time (s) | System Time (s) | Elapsed Time (s) |
|---|---:|---:|---:|
| For Loop | 0.007 | 0.000 | 0.007 |
| Vectorization | 0.000 | 0.000 | 0.000 |

**Which method is faster?**

Based on my results, vectorization was faster than the for loop. The for loop had an elapsed execution time of 0.007 seconds, while vectorization had a recorded elapsed time of 0.000 seconds.

Vectorization is more efficient because it performs calculations on entire vectors instead of processing each student individually through a loop.

Since the dataset only contains 16 students, both methods completed very quickly. The recorded time of zero does not mean that vectorization took no time, but rather that the execution time was too small to be measured at the displayed precision. Execution times may also vary between runs.

---

### Part D: Write an R function that converts numerical grades into letter grades.

```r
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
```

**Explanation:**

I created a function called `letter_grade()` that takes a student's numerical final grade as its argument and returns the corresponding letter grade.

I used `if`, `else if`, and `else` statements to compare the numerical grade with the grading scale provided in the assignment. The conditions are arranged from the highest grade to the lowest grade so that the function returns the correct letter grade as soon as a condition is met.

For example, if a student's final grade is greater than or equal to 93, the function returns an A. If that condition is not met, the function continues checking the remaining grade cutoffs until it finds the appropriate letter grade.

I used the original numerical grades without rounding because the assignment did not specify a rounding policy.

I then created a new column called `Letter_Grade` to store the results. I used a for loop to go through each student and apply the `letter_grade()` function to their numerical final grade.

Finally, I printed the student IDs, numerical final grades, and corresponding letter grades.

**Results:**

| Student | Final Grade (%) | Letter Grade |
|---|---:|:---:|
| 1 | 79.47477 | C+ |
| 2 | 62.73705 | D- |
| 3 | 72.38841 | C- |
| 4 | 85.54977 | B |
| 5 | 76.25614 | C |
| 6 | 68.55705 | D+ |
| 7 | 93.01114 | A |
| 8 | 67.40318 | D+ |
| 9 | 78.56091 | C+ |
| 10 | 89.01250 | B+ |
| 11 | 84.56614 | B |
| 12 | 84.97000 | B |
| 13 | 73.17068 | C |
| 14 | 86.46591 | B |
| 15 | 78.22341 | C+ |
| 16 | 84.84364 | B |

The function successfully assigned a letter grade to all 16 students based on their calculated final grades and the grading scale provided in the assignment.


## Question 3: Parallelize that!

### A.

I connected to the VT VPN and logged into TinkerCliffs using SSH.

```bash
ssh kanichols29@tinkercliffs1.arc.vt.edu
```

I navigated to the required directory and viewed its contents.

```bash
cd /scratch/marquezlab/BIOL2214/
ls
```

### B.

I created a folder with my name and navigated into it.

```bash
mkdir KaitlynNichols
cd KaitlynNichols
pwd
```

### C.

I viewed the script and verified that SampleList.txt contained 58 accession numbers.

```bash
cat ../download_clean_qc.sh
cat ../SampleList.txt
wc -l ../SampleList.txt
```

I first tested one accession to make sure the script worked correctly, requesting 2 CPUs and 8 GB of memory.

```bash
for sample in `head -n 1 ../SampleList.txt`;
do
    sbatch --account=biol2214 --cpus-per-task=2 --mem=8G --export=ALL,sample=$sample ../download_clean_qc.sh
done
```

After confirming that the first sample produced the required files, I submitted the remaining 57 jobs using a loop.

```bash
for sample in `tail -n 57 ../SampleList.txt`;
do
    sbatch --account=biol2214 --cpus-per-task=2 --mem=8G --export=ALL,sample=$sample ../download_clean_qc.sh
done
```

I monitored the progress of my jobs using:

```bash
squeue -u kanichols29
```

Once there were no running or pending jobs remaining, I verified the output files by counting each file type.

```bash
ls *.html | wc -l
ls *.fastq.gz | wc -l
ls *.zip | wc -l
ls *.log | wc -l
ls -d SRR*/ | wc -l
```

**Results:**

| File type | Expected | Actual |
|---|---:|---:|
| HTML files | 116 | 116 |
| FASTQ.GZ files | 116 | 116 |
| ZIP files | 116 | 116 |
| Log files | 58 | 58 |
| Sample folders | 58 | 58 |

**Screenshot of verification:**


<img width="616" height="169" alt="Screenshot 2026-11-29 at 3 40 12 PM" src="https://github.com/user-attachments/assets/4ce4a8b9-e060-4191-a318-3630289cb33b" />


All file counts matched the expected results for the 58 accession numbers. I left all the generated files in my folder, `/scratch/marquezlab/BIOL2214/KaitlynNichols`, for grading.
