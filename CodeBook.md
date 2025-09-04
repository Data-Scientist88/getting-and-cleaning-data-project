# CodeBook

This codebook describes the variables and transformations in the final tidy dataset.

## Source Data

Original data from: [UCI HAR Dataset](http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones)

## Variables

- **subject**: Identifier for each volunteer (1-30)
- **activity**: Activity performed (e.g., WALKING, SITTING, etc.)
- **TimeBodyAccelerometerMeanX**: Average of body accelerometer signal in X direction


## Transformations

- Combined training and test sets
- Selected measurements with mean and standard deviation
- Replaced activity codes with descriptive names
- Renamed variables to be more descriptive
- Created summary data with the average for each subject-activity pair

## Variables

- `subject`: Identifier of the subject (1–30).
- `activity`: Activity performed (e.g., WALKING, SITTING, etc.)
- `TimeBodyAccelerometermeanX`: Time domain BodyAccelerometer signal meanX.
- `TimeBodyAccelerometermeanY`: Time domain BodyAccelerometer signal meanY.
- `TimeBodyAccelerometermeanZ`: Time domain BodyAccelerometer signal meanZ.
- `TimeBodyAccelerometerstdX`: Time domain BodyAccelerometer signal standard deviationX.
- `TimeBodyAccelerometerstdY`: Time domain BodyAccelerometer signal standard deviationY.
- `TimeBodyAccelerometerstdZ`: Time domain BodyAccelerometer signal standard deviationZ.
- `TimeGravityAccelerometermeanX`: Time domain GravityAccelerometer signal meanX.
- `TimeGravityAccelerometermeanY`: Time domain GravityAccelerometer signal meanY.
- `TimeGravityAccelerometermeanZ`: Time domain GravityAccelerometer signal meanZ.
- `TimeGravityAccelerometerstdX`: Time domain GravityAccelerometer signal standard deviationX.
- `TimeGravityAccelerometerstdY`: Time domain GravityAccelerometer signal standard deviationY.
- `TimeGravityAccelerometerstdZ`: Time domain GravityAccelerometer signal standard deviationZ.
- `TimeBodyAccelerometerJerkmeanX`: Time domain BodyAccelerometer signal Jerk meanX.
- `TimeBodyAccelerometerJerkmeanY`: Time domain BodyAccelerometer signal Jerk meanY.
- ...
