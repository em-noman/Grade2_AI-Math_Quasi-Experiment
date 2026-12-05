# ==============================================================================
# Step 3: RQ1 Hypothesis Testing (Pre- vs. Post-Intervention Comparison)
# Generates Manuscript Table 2 (Parametric + Non-Parametric + Effect Size)
# ==============================================================================

# Pre vs Post
paired_list <- list(
  c("Pre_Total_Score",  "Post_Total_Score",  "Total Score (out of 10)"),
  c("Pre_SecA_Score",   "Post_SecA_Score",   "Sec A: Standard Subtraction (out of 5)"),
  c("Pre_SecB_Simple",  "Post_SecB_Simple",  "Sec B: Simple Word Problems (out of 2)"),
  c("Pre_SecB_Complex", "Post_SecB_Complex", "Sec B: Complex Word Problems (out of 3)"),
  c("Pre_Blank_Count",  "Post_Blank_Count",  "Unanswered/Blank Items (out of 10)")
)

# Mean, SD, Median, IQR, t-test, Wilcoxon এবং Cohen's d 
table2_rq1 <- map_dfr(paired_list, function(v) {
  pre_x  <- df[[v[1]]]
  post_x <- df[[v[2]]]
  diff_x <- post_x - pre_x
  
  t_out <- t.test(post_x, pre_x, paired = TRUE)
  w_out <- wilcox.test(post_x, pre_x, paired = TRUE, exact = FALSE)
  d_val <- mean(diff_x) / sd(diff_x)
  
  tibble(
    Outcome_Measure = v[3],
    Pre_Mean_SD     = sprintf("%.2f (%.2f)", mean(pre_x), sd(pre_x)),
    Post_Mean_SD    = sprintf("%.2f (%.2f)", mean(post_x), sd(post_x)),
    Mean_Diff       = round(mean(diff_x), 2),
    Pre_Med_IQR     = sprintf("%.1f (%.2f)", median(pre_x), IQR(pre_x)),
    Post_Med_IQR    = sprintf("%.1f (%.2f)", median(post_x), IQR(post_x)),
    t_stat          = round(as.numeric(t_out$statistic), 3),
    t_p_value       = round(t_out$p.value, 4),
    Cohens_d        = round(d_val, 2),
    Wilcoxon_V      = as.numeric(w_out$statistic),
    Wilcoxon_p      = round(w_out$p.value, 4)
  )
})
View(table2_rq1)

table2_clean <- table2_rq1 %>%
  mutate(
    `Pre-Test\nM (SD) [Mdn, IQR]`  = paste0(Pre_Mean_SD, "\n[", Pre_Med_IQR, "]"),
    `Post-Test\nM (SD) [Mdn, IQR]` = paste0(Post_Mean_SD, "\n[", Post_Med_IQR, "]"),
    `Mean Gain`                    = sprintf("%+.2f", Mean_Diff),
    `Paired t (p)`                 = paste0(sprintf("%.2f", t_stat), " (", ifelse(t_p_value < .001, "< .001", sprintf("%.3f", t_p_value)), ")"),
    `Wilcoxon V (p)`               = paste0(Wilcoxon_V, " (", ifelse(Wilcoxon_p < .001, "< .001", sprintf("%.3f", Wilcoxon_p)), ")"),
    `Cohen's d`                    = sprintf("%.2f", Cohens_d)
  ) %>%
  select(
    `Outcome Measure` = Outcome_Measure,
    `Pre-Test\nM (SD) [Mdn, IQR]`,
    `Post-Test\nM (SD) [Mdn, IQR]`,
    `Mean Gain`,
    `Paired t (p)`,
    `Wilcoxon V (p)`,
    `Cohen's d`
  )

ft_table2 <- flextable(table2_clean) %>%
  theme_booktabs() %>%
  font(fontname = "Times New Roman", part = "all") %>%
  fontsize(size = 8.5, part = "all") %>%
  bold(part = "header") %>%
  align(j = 1, align = "left", part = "all") %>%
  align(j = 2:7, align = "center", part = "all") %>%
  padding(padding.left = 2, padding.right = 2, padding.top = 4, padding.bottom = 4, part = "all") %>%
  width(j = 1, width = 1.8) %>%
  width(j = 2:3, width = 1.05) %>%
  width(j = 4, width = 0.65) %>%
  width(j = 5:6, width = 0.75) %>%
  width(j = 7, width = 0.45)
save_as_docx(ft_table2, path = "Figures/tables/Table2_RQ1_Pre_Post.docx")

cat("\n--- Table 2: Pre- vs. Post-Intervention Learning Outcomes (RQ1) ---\n")
print(as.data.frame(table2_rq1))