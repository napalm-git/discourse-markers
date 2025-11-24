library(tidyverse)
library(scales)

# ---------------------------
# 0) Shared settings
# ---------------------------
age_levels <- c("Youth", "Adults", "Seniors")

age_colors <- c(
  "Youth"   = "dodgerblue3",
  "Adults"  = "darkgreen",
  "Seniors" = "firebrick"
)

cat_colors <- c(
  "DM"     = "blue",
  "Not DM" = "red"
)

base_theme <- theme_minimal(base_size = 14) +
  theme(
    panel.grid = element_blank(),
    plot.title = element_text(hjust = 0.5, face = "bold"),
    legend.position = "bottom",
    legend.title = element_text(size = 10),
    legend.text  = element_text(size = 9)
  )

# ---------------------------
# 1) DM vs Not DM (100% stacked)
# ---------------------------
df <- data.frame(
  AgeGroup = c("Youth", "Adults", "Seniors"),
  DM       = c(76.55, 72.60, 66.78),
  Not.DM   = c(23.45, 27.40, 33.22)   # keep if your real data uses dots
)

# Robust rename (handles Not.DM / Not DM / Not_Dm etc.)
df <- df %>%
  rename(`Not DM` = matches("^Not[\\. _]?DM$", ignore.case = TRUE))

df_long <- df %>%
  pivot_longer(cols = c(DM, `Not DM`),
               names_to = "Category",
               values_to = "Percent") %>%
  mutate(
    AgeGroup = factor(AgeGroup, levels = age_levels),
    Category = factor(Category, levels = c("DM", "Not DM"))
  )

p_dm_notdm <- ggplot(df_long, aes(AgeGroup, Percent, fill = Category)) +
  geom_col(position = "fill", width = 0.9) +
  geom_text(
    aes(label = paste0(round(Percent, 1), "%")),
    position = position_fill(vjust = 0.5),
    color = "white",
    size = 4
  ) +
  scale_y_continuous(labels = percent_format(scale = 1)) +
  scale_fill_manual(values = cat_colors) +
  labs(
    title = "DM vs Not DM by Age Group",
    x = NULL, y = NULL, fill = "Category"
  ) +
  base_theme

print(p_dm_notdm)

# ---------------------------
# 2) Top 5 DM functions
# ---------------------------
dm_data <- data.frame(
  AgeGroup = rep(age_levels, each = 5),
  Function = c(
    # Youth DM top 5
    "Reformulation", "Discourse Management", "Attitude/Evaluation/Emphasis",
    "Approximation", "Hedge/Mitigator",
    # Adults DM top 5
    "Reformulation", "Discourse Management", "Metadiscourse/Metalinguistic",
    "Hedge/Mitigator", "Approximation",
    # Seniors DM top 5
    "Hedge/Mitigator", "Discourse Management", "Reformulation",
    "Metadiscourse/Metalinguistic", "Approximation"
  ),
  Percent = c(
    16.86, 9.79, 8.13, 7.20, 7.20,
    19.20, 9.33, 6.93, 6.67, 6.60,
    10.51, 9.31, 9.10, 7.05, 7.05
  )
) %>%
  mutate(AgeGroup = factor(AgeGroup, levels = age_levels))

p_dm_funcs <- ggplot(dm_data, aes(Function, Percent, fill = AgeGroup)) +
  geom_col(position = position_dodge(width = 0.9), width = 0.8) +
  scale_fill_manual(values = age_colors) +
  labs(
    title = "Most frequent DM functions by age group",
    x = NULL, y = NULL, fill = "Age group"
  ) +
  base_theme +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

print(p_dm_funcs)

# ---------------------------
# 3) Top 5 Not DM functions
# ---------------------------
notdm_data <- data.frame(
  AgeGroup = rep(age_levels, each = 5),
  Function = c(
    # Youth Not DM top 5
    "Literal/Grammatical", "Attitude/Evaluation/Emphasis", "Uncategorised",
    "Stance/Positioning", "Filler/Hesitation",
    # Adults Not DM top 5
    "Attitude/Evaluation/Emphasis", "Literal/Grammatical", "Stance/Positioning",
    "Uncategorised", "Discourse Management",
    # Seniors Not DM top 5
    "Literal/Grammatical", "Attitude/Evaluation/Emphasis", "Comparison/Contrast",
    "Discourse Management", "Stance/Positioning"
  ),
  Percent = c(
    8.46, 7.73, 3.00, 0.93, 1.00,
    7.13, 3.47, 3.87, 5.47, 1.80,
    8.89, 5.57, 2.40, 3.10, 3.46
  )
) %>%
  mutate(AgeGroup = factor(AgeGroup, levels = age_levels))

p_notdm_funcs <- ggplot(notdm_data, aes(Function, Percent, fill = AgeGroup)) +
  geom_col(position = position_dodge(width = 0.9), width = 0.8) +
  scale_fill_manual(values = age_colors) +
  labs(
    title = "Most frequent Not DM functions by age group",
    x = NULL, y = NULL, fill = "Age group"
  ) +
  base_theme +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

print(p_notdm_funcs)
