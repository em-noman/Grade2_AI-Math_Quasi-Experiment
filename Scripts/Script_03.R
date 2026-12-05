# ==============================================================================
# Step 2: Descriptive Statistics & Normality Testing (Shapiro-Wilk)
# ==============================================================================
# Sample Demographics
cat("--- Gender Distribution ---\n")
print(table(df$Gender))
print(round(prop.table(table(df$Gender)) * 100, 1))

# Mean, SD, Median, and IQR 
library(tidyverse)
library(flextable)
desc_stats <- df %>%
  select(
    Baseline_Math_Grade,
    Pre_SecA_Score, Post_SecA_Score,
    Pre_SecB_Simple, Post_SecB_Simple,
    Pre_SecB_Complex, Post_SecB_Complex,
    Pre_Total_Score, Post_Total_Score, Total_Score_Gain,
    Complex_Word_Gain,
    Pre_Blank_Count, Post_Blank_Count, Blank_Reduction,
    Int_Attendance, Active_Participation, Peer_Discussion, Scaffolding_Need
  ) %>%
  get_summary_stats(type = "common") %>%
  select(variable, n, mean, sd, median, iqr, min, max)

cat("\n--- Descriptive Statistics Summary ---\n")
print(as.data.frame(desc_stats))



# ফোল্ডার নিশ্চিত করা
dir.create("figures/tables", recursive = TRUE, showWarnings = FALSE)

# ১. Table 1 (Descriptive Summary) সুন্দর ফরম্যাটে তৈরি ও DOCX সেভ
table1_clean <- desc_stats %>%
  mutate(
    `Mean (SD)`    = sprintf("%.2f (%.2f)", mean, sd),
    `Median (IQR)` = sprintf("%.1f (%.2f)", median, iqr),
    `Min - Max`    = paste0(min, " - ", max)
  ) %>%
  select(Variable = variable, n, `Mean (SD)`, `Median (IQR)`, `Min - Max`)

ft_table1 <- flextable(table1_clean) %>%
  theme_booktabs() %>%
  font(fontname = "Times New Roman", part = "all") %>%
  fontsize(size = 10, part = "all") %>%
  bold(part = "header") %>%
  align(j = 2:5, align = "center", part = "all") %>%
  autofit()
save_as_docx(ft_table1, path = "Figures/tables/Table1_Descriptive.docx")


# Normality check (Shapiro-Wilk Test)
cat("\n--- Shapiro-Wilk Normality Test on Gain/Difference Scores ---\n")
normality_results <- df %>%
  shapiro_test(Total_Score_Gain, Complex_Word_Gain, Blank_Reduction)

print(as.data.frame(normality_results))




