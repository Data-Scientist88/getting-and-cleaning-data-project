# Getting and Cleaning Data Course Project

This project performs the cleaning and tidying of the UCI HAR Dataset.

## Files

- `run_analysis.R`: Main script to clean the data
- `CodeBook.md`: Description of variables, data, and transformations
- `tidy_dataset.txt`: Final tidy data set
- `README.md`: This file

## Steps Performed

1. Merged training and test sets
2. Extracted mean and standard deviation measurements
3. Used descriptive activity names
4. Labeled variables with descriptive names
5. Created tidy dataset with the average of each variable for each activity and each subject

## How to Run

1. Download and unzip the dataset into your working directory.
2. Open `run_analysis.R` in R or RStudio.
3. Run the script to generate `tidy_dataset.txt`.
