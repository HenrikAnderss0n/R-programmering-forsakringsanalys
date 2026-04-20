# Figurer

# Fördelning av försäkringskostnader
p_charges <- ggplot(data_ready, aes(x = charges)) +
  geom_histogram(bins = 30) +
  labs(
    title = "Fördelning av försäkringskostnader",
    x = "Kostnad",
    y = "Antal"
  )

print(p_charges)

# Ålder och kostnad uppdelat efter kronisk sjukdom
p_age <- ggplot(data_ready, aes(x = age, y = charges, color = chronic_condition)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Ålder och försäkringskostnad",
    x = "Ålder",
    y = "Kostnad",
    color = "Kronisk sjukdom"
  )

print(p_age)

# BMI och kostnad uppdelat efter rökning
p_bmi <- ggplot(data_ready, aes(x = bmi, y = charges, color = smoker)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "BMI och försäkringskostnad",
    x = "BMI",
    y = "Kostnad",
    color = "Rökare"
  )

print(p_bmi)

# Kostnad beroende på försäkringsplan
p_plan <- ggplot(data_ready, aes(x = plan_type, y = charges)) +
  geom_boxplot() +
  labs(
    title = "Försäkringskostnad per försäkringsplan",
    x = "Försäkringsplan",
    y = "Kostnad"
  )

print(p_plan)

# Spara figurer
ggsave("figures/charges_histogram.png", p_charges, width = 8, height = 5)
ggsave("figures/age_charges.png", p_age, width = 8, height = 5)
ggsave("figures/bmi_charges.png", p_bmi, width = 8, height = 5)
ggsave("figures/plan_charges.png", p_plan, width = 8, height = 5)