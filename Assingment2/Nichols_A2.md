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

**Results:**

<img width="928" height="662" alt="Screenshot 2026-11-29 at 1 44 31 PM" src="https://github.com/user-attachments/assets/9821365c-762a-41ed-930c-af1b6d134a80" />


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

**Results:**

| Outcome | Probability | Percentage |
|---|---|---|
| Exactly 7 | 0.1652 | 16.52% |
| Less than 7 | 0.4173 | 41.73% |
| More than 7 | 0.4175 | 41.75% |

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

**Results:**

- Probability: 0.001983194
- Percentage: 0.1983194%
