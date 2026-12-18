# Getting and Cleaning Data Course Project

This project uses the UCI Human Activity Recognition Using Smartphones dataset.

## Files
- `run_analysis.R`: base R script for all five assignment steps.
- `tidy_data.txt`: tidy output, 180 rows by 68 columns, space-delimited with header.
- `CodeBook.md`: variable definitions and transformations.

## How to run
Extract the original Coursera UCI HAR Dataset ZIP. Put `run_analysis.R` in the parent directory of `UCI HAR Dataset` (or directly inside that folder). Set the RStudio working directory to the location containing the script, and run `source("run_analysis.R")`. It writes `tidy_data.txt` in the current working directory. No additional R packages required.

## Method
Combine 7,352 training and 2,947 test rows; select 66 original `mean()`/`std()` features; map six activities to names; rename variables; average every feature for every subject/activity pair. Expected output: 30 x 6 = 180 rows, with 66 measurements plus two identifiers.

## Source
UCI Human Activity Recognition Using Smartphones dataset (Reyes-Ortiz et al., 2012), as supplied in the Coursera project.
