# Regressionsanalys

# Modell 1: enklare modell
model1 <- lm(charges ~ age + bmi + smoker, data = data_ready)

# Modell 2: mer omfattande modell
model2 <- lm(
  charges ~ age + bmi + children + smoker + sex + region +
    exercise_level + chronic_condition + plan_type +
    history_score,
  data = data_ready
)

summary(model1)
summary(model2)

# Enkel jämförelse av modellerna
model_comparison <- tibble(
  model = c("Model 1", "Model 2"),
  r_squared = c(summary(model1)$r.squared, summary(model2)$r.squared),
  adjusted_r_squared = c(summary(model1)$adj.r.squared, summary(model2)$adj.r.squared)
)

print(model_comparison)

# Residualplot för båda modellerna
model1_diagnostics <- data_ready %>%
  mutate(
    fitted_value = fitted(model1),
    residual = resid(model1),
    model = "Model 1"
  )

model2_diagnostics <- data_ready %>%
  mutate(
    fitted_value = fitted(model2),
    residual = resid(model2),
    model = "Model 2"
  )

residual_plot <- bind_rows(model1_diagnostics, model2_diagnostics) %>%
  ggplot(aes(x = fitted_value, y = residual)) +
  geom_point(alpha = 0.4) +
  geom_hline(yintercept = 0, linetype = "dashed", color = "red") +
  facet_wrap(~ model) +
  labs(
    title = "Residualer i modell 1 och modell 2",
    x = "Predikterade kostnader",
    y = "Residualer"
  )

residual_plot

ggsave("figures/residual_plot.png", residual_plot, width = 8, height = 5)
