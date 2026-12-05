# ==============================================================================
# Project: Visual & Scaffolded Intervention for Grade 2 Subtraction Word Problems
# Step 1: Data Import & Integrity Verification
# ==============================================================================

required_packages <- c("tidyverse", "rstatix", "gtsummary", "patchwork", "report")
new_packages <- required_packages[!(required_packages %in% installed.packages()[,"Package"])]
if(length(new_packages)) install.packages(new_packages)
library(tidyverse)
library(rstatix)
library(gtsummary)
library(patchwork)
library(report)
df <- read_csv("Data/Grade2_complete_pre_post_data.csv", show_col_types = FALSE) %>%
  mutate(
    Student_ID = as.character(Student_ID),
    Gender = factor(Gender, levels = c("Male", "Female"))
  )
cat("Total Sample Size (n):", nrow(df), "\n")
cat("Total Variables:", ncol(df), "\n\n")
glimpse(df)

cat("\n--- Missing Values per Column ---\n")
print(colSums(is.na(df)))

consistency_check <- df %>%
  mutate(
    pre_sum_ok = (Pre_SecA_Score + Pre_SecB_Simple + Pre_SecB_Complex) == Pre_Total_Score,
    post_sum_ok = (Post_SecA_Score + Post_SecB_Simple + Post_SecB_Complex) == Post_Total_Score,
    gain_ok = (Post_Total_Score - Pre_Total_Score) == Total_Score_Gain,
    complex_gain_ok = (Post_SecB_Complex - Pre_SecB_Complex) == Complex_Word_Gain
  )

cat("\n--- Data Integrity Status (All should be 18) ---\n")
cat("Pre-test sum accurate:", sum(consistency_check$pre_sum_ok), "/ 18\n")
cat("Post-test sum accurate:", sum(consistency_check$post_sum_ok), "/ 18\n")
cat("Total gain accurate:", sum(consistency_check$gain_ok), "/ 18\n")
cat("Complex gain accurate:", sum(consistency_check$complex_gain_ok), "/ 18\n")





