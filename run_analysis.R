library(dplyr)

# 1. Load data
x_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt")

x_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt")

features <- read.table("UCI HAR Dataset/features.txt")
activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt")

# 2. Keep ONLY mean() and std() - using original features list, before R renames them
keep <- grepl("mean\\(\\)|std\\(\\)", features$V2)
x_train <- x_train[, keep]
x_test <- x_test[, keep]
colnames(x_train) <- features$V2[keep]
colnames(x_test) <- features$V2[keep]

# 3. Merge train + test
x <- rbind(x_train, x_test)
y <- rbind(y_train, y_test)
subject <- rbind(subject_train, subject_test)
merged <- cbind(subject, y, x)
colnames(merged)[1:2] <- c("subject", "code")

# 4. Descriptive activity names
merged$activity <- activity_labels$V2[merged$code]
merged$code <- NULL

# 5. Clean variable names
names(merged) <- gsub("^t", "Time", names(merged))
names(merged) <- gsub("^f", "Frequency", names(merged))
names(merged) <- gsub("Acc", "Accelerometer", names(merged))
names(merged) <- gsub("Gyro", "Gyroscope", names(merged))
names(merged) <- gsub("Mag", "Magnitude", names(merged))
names(merged) <- gsub("BodyBody", "Body", names(merged))

# 6. Tidy data - average of each variable for each subject + activity
final <- merged %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop")

# 7. Save
write.table(final, "tidy_data.txt", row.names = FALSE)