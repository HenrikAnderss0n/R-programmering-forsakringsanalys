# Beskrivande analys

# Sammanfattning av försäkringskostnader
charges_summary <- data_ready %>%
  summarise(
    mean_charges = mean(charges, na.rm = TRUE),
    median_charges = median(charges, na.rm = TRUE),
    sd_charges = sd(charges, na.rm = TRUE),
    min_charges = min(charges, na.rm = TRUE),
    max_charges = max(charges, na.rm = TRUE)
  )

print(charges_summary)

# Genomsnittlig kostnad per rökstatus
charges_by_smoker <- data_ready %>%
  group_by(smoker) %>%
  summarise(
    mean_charges = mean(charges, na.rm = TRUE),
    median_charges = median(charges, na.rm = TRUE),
    n = n()
  )

print(charges_by_smoker)

# Genomsnittlig kostnad per kronisk sjukdom
charges_by_condition <- data_ready %>%
  group_by(chronic_condition) %>%
  summarise(
    mean_charges = mean(charges, na.rm = TRUE),
    median_charges = median(charges, na.rm = TRUE),
    n = n()
  )

print(charges_by_condition)

# Genomsnittlig kostnad per försäkringsplan
charges_by_plan <- data_ready %>%
  group_by(plan_type) %>%
  summarise(
    mean_charges = mean(charges, na.rm = TRUE),
    median_charges = median(charges, na.rm = TRUE),
    n = n()
  )

print(charges_by_plan)

# Genomsnittlig kostnad per motionsnivå
charges_by_exercise <- data_ready %>%
  group_by(exercise_level) %>%
  summarise(
    mean_charges = mean(charges, na.rm = TRUE),
    median_charges = median(charges, na.rm = TRUE),
    n = n()
  )

print(charges_by_exercise)