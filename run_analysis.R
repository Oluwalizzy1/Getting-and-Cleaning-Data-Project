# Getting and Cleaning Data Course Project
# Run from a directory containing the original UCI HAR Dataset folder.
# Uses base R only. Outputs tidy_data.txt in the working directory.

root <- if (dir.exists("UCI HAR Dataset")) "UCI HAR Dataset" else "."
file_at <- function(...) file.path(root, ...)
features <- read.table(file_at("features.txt"), stringsAsFactors = FALSE)
activities <- read.table(file_at("activity_labels.txt"), stringsAsFactors = FALSE)
# Include only features explicitly ending in -mean() or -std(), not meanFreq().
keep <- grep("-(mean|std)\\(\\)", features$V2)
# Use the complete 561-column feature matrices and select the relevant columns.
read_partition <- function(part) {
  x <- read.table(file_at(part, paste0("X_", part, ".txt")), header = FALSE)
  x <- x[, keep, drop = FALSE]
  names(x) <- features$V2[keep]
  y <- read.table(file_at(part, paste0("y_", part, ".txt")), header = FALSE)[[1]]
  subject <- read.table(file_at(part, paste0("subject_", part, ".txt")), header = FALSE)[[1]]
  stopifnot(nrow(x) == length(y), length(y) == length(subject))
  data.frame(subject = subject, activity = activities$V2[match(y, activities$V1)],
             x, check.names = FALSE)
}
combined <- rbind(read_partition("train"), read_partition("test"))
stopifnot(nrow(combined) == 10299, ncol(combined) == 68)
# Give measurement variables readable, unique names.
clean_names <- function(x) {
  x <- sub("^tBody", "TimeBody", x)
  x <- sub("^tGravity", "TimeGravity", x)
  x <- sub("^fBody", "FrequencyBody", x)
  x <- gsub("BodyBody", "Body", x, fixed = TRUE)
  x <- gsub("-mean()", "Mean", x, fixed = TRUE)
  x <- gsub("-std()", "Std", x, fixed = TRUE)
  gsub("-", "", x, fixed = TRUE)
}
names(combined)[-(1:2)] <- clean_names(names(combined)[-(1:2)])
stopifnot(!anyDuplicated(names(combined)), !anyNA(combined))
# One row per subject/activity; means for all 66 selected measurements.
tidy <- aggregate(combined[-(1:2)], by = combined[c("subject", "activity")], FUN = mean)
tidy <- tidy[order(tidy$subject, tidy$activity), ]
row.names(tidy) <- NULL
stopifnot(nrow(tidy) == 180, ncol(tidy) == 68)
write.table(tidy, file = "tidy_data.txt", quote = FALSE,
            row.names = FALSE, sep = " ", na = "NA", digits = 12)
cat("Created tidy_data.txt:", nrow(tidy), "rows and", ncol(tidy), "columns\n")
