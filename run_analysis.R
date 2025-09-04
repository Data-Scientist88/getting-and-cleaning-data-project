# Load required package
library(dplyr)

# Set working directory
setwd("C:/Users/golnaz/Downloads/getdata_projectfiles_UCI HAR Dataset (1)/")


if (!file.exists("UCI HAR Dataset/features.txt")) {
  stop("Dataset not found. Please check your working directory and unzip the data.")
}

# 1. Load metadata
features <- read.table("UCI HAR Dataset/features.txt", col.names = c("index", "feature"))
activities <- read.table("UCI HAR Dataset/activity_labels.txt", col.names = c("code", "activity"))

# 2. Load training and test datasets
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt", col.names = "subject")
x_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt", col.names = "code")

subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt", col.names = "subject")
x_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt", col.names = "code")

# 3. Merge train/test sets
X <- rbind(x_train, x_test)
Y <- rbind(y_train, y_test)
Subject <- rbind(subject_train, subject_test)

# 4. Extract only mean() and std() measurements
selected_indices <- grep("mean\\(\\)|std\\(\\)", features$feature)
X_selected <- X[, selected_indices]

# 5. Clean up variable names
clean_names <- features$feature[selected_indices]
clean_names <- gsub("^t", "Time", clean_names)
clean_names <- gsub("^f", "Frequency", clean_names)
clean_names <- gsub("Acc", "Accelerometer", clean_names)
clean_names <- gsub("Gyro", "Gyroscope", clean_names)
clean_names <- gsub("Mag", "Magnitude", clean_names)
clean_names <- gsub("BodyBody", "Body", clean_names)
clean_names <- gsub("[()\\-]", "", clean_names)
colnames(X_selected) <- clean_names

# 6. Combine subject, activity, and measurements
tidy_data <- cbind(subject = Subject$subject, activity_code = Y$code, X_selected)

# 7. Replace activity codes with descriptive names
tidy_data$activity_code <- activities[tidy_data$activity_code, "activity"]
names(tidy_data)[2] <- "activity"

# 8. Create tidy dataset with the average of each variable for each subject and activity
final_data <- tidy_data %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean))

str(final_data)
cat("Number of variables in final dataset:", ncol(final_data), "\n")

# 9. Write tidy dataset to file
write.table(final_data, "tidy_dataset.txt", row.name = FALSE)
