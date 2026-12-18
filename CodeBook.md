# CodeBook: Human Activity Recognition Tidy Data

The original UCI HAR dataset records smartphone accelerometer and gyroscope features for 30 subjects performing six activities. The output `tidy_data.txt` has 180 rows (subject/activity pairs) and 68 columns: `subject`, `activity`, and 66 measurement averages.

- `subject`: participant identifier, 1 to 30.
- `activity`: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, or LAYING.
- `Time` and `Frequency`: time-domain and Fourier frequency-domain measurements.
- `Body`/`Gravity`: acceleration source; `Acc`: acceleration; `Gyro`: angular velocity; `Jerk`: derivative; `Mag`: magnitude.
- `Mean`/`Std`: original mean()/standard deviation feature. Each output value is the arithmetic mean of that feature across all windows for the subject/activity.
- `X`, `Y`, `Z`: sensor axes.
- Measurements are normalized, dimensionless features, originally bounded [-1,1], rather than raw sensor units.

## Variables
| Output | Original feature |
|---|---|
| `TimeBodyAccMeanX` | `tBodyAcc-mean()-X` |
| `TimeBodyAccMeanY` | `tBodyAcc-mean()-Y` |
| `TimeBodyAccMeanZ` | `tBodyAcc-mean()-Z` |
| `TimeBodyAccStdX` | `tBodyAcc-std()-X` |
| `TimeBodyAccStdY` | `tBodyAcc-std()-Y` |
| `TimeBodyAccStdZ` | `tBodyAcc-std()-Z` |
| `TimeGravityAccMeanX` | `tGravityAcc-mean()-X` |
| `TimeGravityAccMeanY` | `tGravityAcc-mean()-Y` |
| `TimeGravityAccMeanZ` | `tGravityAcc-mean()-Z` |
| `TimeGravityAccStdX` | `tGravityAcc-std()-X` |
| `TimeGravityAccStdY` | `tGravityAcc-std()-Y` |
| `TimeGravityAccStdZ` | `tGravityAcc-std()-Z` |
| `TimeBodyAccJerkMeanX` | `tBodyAccJerk-mean()-X` |
| `TimeBodyAccJerkMeanY` | `tBodyAccJerk-mean()-Y` |
| `TimeBodyAccJerkMeanZ` | `tBodyAccJerk-mean()-Z` |
| `TimeBodyAccJerkStdX` | `tBodyAccJerk-std()-X` |
| `TimeBodyAccJerkStdY` | `tBodyAccJerk-std()-Y` |
| `TimeBodyAccJerkStdZ` | `tBodyAccJerk-std()-Z` |
| `TimeBodyGyroMeanX` | `tBodyGyro-mean()-X` |
| `TimeBodyGyroMeanY` | `tBodyGyro-mean()-Y` |
| `TimeBodyGyroMeanZ` | `tBodyGyro-mean()-Z` |
| `TimeBodyGyroStdX` | `tBodyGyro-std()-X` |
| `TimeBodyGyroStdY` | `tBodyGyro-std()-Y` |
| `TimeBodyGyroStdZ` | `tBodyGyro-std()-Z` |
| `TimeBodyGyroJerkMeanX` | `tBodyGyroJerk-mean()-X` |
| `TimeBodyGyroJerkMeanY` | `tBodyGyroJerk-mean()-Y` |
| `TimeBodyGyroJerkMeanZ` | `tBodyGyroJerk-mean()-Z` |
| `TimeBodyGyroJerkStdX` | `tBodyGyroJerk-std()-X` |
| `TimeBodyGyroJerkStdY` | `tBodyGyroJerk-std()-Y` |
| `TimeBodyGyroJerkStdZ` | `tBodyGyroJerk-std()-Z` |
| `TimeBodyAccMagMean` | `tBodyAccMag-mean()` |
| `TimeBodyAccMagStd` | `tBodyAccMag-std()` |
| `TimeGravityAccMagMean` | `tGravityAccMag-mean()` |
| `TimeGravityAccMagStd` | `tGravityAccMag-std()` |
| `TimeBodyAccJerkMagMean` | `tBodyAccJerkMag-mean()` |
| `TimeBodyAccJerkMagStd` | `tBodyAccJerkMag-std()` |
| `TimeBodyGyroMagMean` | `tBodyGyroMag-mean()` |
| `TimeBodyGyroMagStd` | `tBodyGyroMag-std()` |
| `TimeBodyGyroJerkMagMean` | `tBodyGyroJerkMag-mean()` |
| `TimeBodyGyroJerkMagStd` | `tBodyGyroJerkMag-std()` |
| `FrequencyBodyAccMeanX` | `fBodyAcc-mean()-X` |
| `FrequencyBodyAccMeanY` | `fBodyAcc-mean()-Y` |
| `FrequencyBodyAccMeanZ` | `fBodyAcc-mean()-Z` |
| `FrequencyBodyAccStdX` | `fBodyAcc-std()-X` |
| `FrequencyBodyAccStdY` | `fBodyAcc-std()-Y` |
| `FrequencyBodyAccStdZ` | `fBodyAcc-std()-Z` |
| `FrequencyBodyAccJerkMeanX` | `fBodyAccJerk-mean()-X` |
| `FrequencyBodyAccJerkMeanY` | `fBodyAccJerk-mean()-Y` |
| `FrequencyBodyAccJerkMeanZ` | `fBodyAccJerk-mean()-Z` |
| `FrequencyBodyAccJerkStdX` | `fBodyAccJerk-std()-X` |
| `FrequencyBodyAccJerkStdY` | `fBodyAccJerk-std()-Y` |
| `FrequencyBodyAccJerkStdZ` | `fBodyAccJerk-std()-Z` |
| `FrequencyBodyGyroMeanX` | `fBodyGyro-mean()-X` |
| `FrequencyBodyGyroMeanY` | `fBodyGyro-mean()-Y` |
| `FrequencyBodyGyroMeanZ` | `fBodyGyro-mean()-Z` |
| `FrequencyBodyGyroStdX` | `fBodyGyro-std()-X` |
| `FrequencyBodyGyroStdY` | `fBodyGyro-std()-Y` |
| `FrequencyBodyGyroStdZ` | `fBodyGyro-std()-Z` |
| `FrequencyBodyAccMagMean` | `fBodyAccMag-mean()` |
| `FrequencyBodyAccMagStd` | `fBodyAccMag-std()` |
| `FrequencyBodyAccJerkMagMean` | `fBodyBodyAccJerkMag-mean()` |
| `FrequencyBodyAccJerkMagStd` | `fBodyBodyAccJerkMag-std()` |
| `FrequencyBodyGyroMagMean` | `fBodyBodyGyroMag-mean()` |
| `FrequencyBodyGyroMagStd` | `fBodyBodyGyroMag-std()` |
| `FrequencyBodyGyroJerkMagMean` | `fBodyBodyGyroJerkMag-mean()` |
| `FrequencyBodyGyroJerkMagStd` | `fBodyBodyGyroJerkMag-std()` |

## Processing
Merge train and test observations, retain only original `-mean()` and `-std()` columns (not `meanFreq()`), replace numeric activity labels with names, rename columns, then calculate one mean for every measurement by subject and activity. No imputation or further scaling.
