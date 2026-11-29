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
