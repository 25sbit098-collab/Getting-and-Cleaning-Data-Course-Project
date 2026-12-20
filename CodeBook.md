# CodeBook

## tidy_data.txt - 180 rows, 68 columns

### Identifiers
- `subject` - 1 to 30, person who performed activity
- `activity` - WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING

### Measurements (66 variables)
Average of each original variable, grouped by subject + activity.
All are numeric, normalized -1 to 1.

- `TimeBodyAccelerometer-mean()-X` etc. - Time domain signals
- `FrequencyBodyAccelerometer-mean()-X` etc. - Frequency domain signals
- `...-std()...` - Standard deviation of each signal
- Prefixes: Time = time domain, Frequency = frequency domain
- Accelerometer / Gyroscope / Magnitude

## Transformations
1. Merged train/test
2. Kept only mean() and std()
3. Replaced activity codes 1-6 with names
4. Cleaned names: t->Time, f->Frequency, Acc->Accelerometer, Gyro->Gyroscope, Mag->Magnitude, BodyBody->Body
5. Grouped by subject + activity, took mean
