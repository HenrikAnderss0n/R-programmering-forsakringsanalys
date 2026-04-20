# Dataförståelse

glimpse(data)
dim(data)
summary(data)

# Variabeltyper
tibble(
  variabel = names(data),
  datatyp = sapply(data, class)
)

# Saknade värden
colSums(is.na(data))

# Kontroll av kategoriska variabler
count(data, sex)
count(data, region)
count(data, smoker)
count(data, chronic_condition)
count(data, exercise_level)
count(data, plan_type)

# Datastädning och förberedelse

data_ready <- data %>%
  mutate(
    sex = str_trim(sex),
    sex = str_to_lower(sex),
    region = str_trim(region),
    region = str_to_lower(region),
    smoker = str_trim(smoker),
    smoker = str_to_lower(smoker),
    chronic_condition = str_trim(chronic_condition),
    chronic_condition = str_to_lower(chronic_condition),
    exercise_level = str_trim(exercise_level),
    exercise_level = str_to_lower(exercise_level),
    plan_type = str_trim(plan_type),
    plan_type = str_to_lower(plan_type)
  ) %>%
  mutate(
    bmi = if_else(is.na(bmi), median(bmi, na.rm = TRUE), bmi),
    annual_checkups = if_else(is.na(annual_checkups), median(annual_checkups, na.rm = TRUE), annual_checkups),
    exercise_level = replace_na(exercise_level, "unknown"),
    history_score = prior_accidents + prior_claims
  ) %>%
  mutate(
    sex = as.factor(sex),
    region = as.factor(region),
    smoker = as.factor(smoker),
    chronic_condition = as.factor(chronic_condition),
    exercise_level = as.factor(exercise_level),
    plan_type = as.factor(plan_type)
  )

print(colSums(is.na(data_ready)))
glimpse(data_ready)