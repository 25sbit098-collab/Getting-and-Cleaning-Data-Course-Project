# Getting and Cleaning Data - Course Project

## Files
- `run_analysis.R` - R script that cleans the data
- `tidy_data.txt` - Final tidy data set (180 rows x 68 columns)
- `CodeBook.md` - Describes variables and transformations

## How to run
1. Download and unzip UCI HAR Dataset into working directory
2. In RStudio, run: `source("run_analysis.R")`
3. Output `tidy_data.txt` will be created

## What the script does
1. Merges train and test data (10299 observations)
2. Extracts only mean() and std() measurements (66 variables)
3. Uses descriptive activity names (WALKING, SITTING, etc.)
4. Labels variables with descriptive names (Time, Frequency, Accelerometer, Gyroscope, etc.)
5. Creates tidy data with average of each variable for each subject (30) and activity (6) = 180 rows
