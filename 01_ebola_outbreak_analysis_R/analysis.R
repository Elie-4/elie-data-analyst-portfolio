
# Ebola Outbreak Data Analysis
# Run from this project directory: source("analysis.R")
# Required packages: tidyverse, lubridate, scales

library(tidyverse)
library(lubridate)
library(scales)

dir.create("outputs", showWarnings = FALSE)
dir.create("figures", showWarnings = FALSE)

# Import and clean data
raw_ebola <- read_csv("data/ebola_data.csv", show_col_types = FALSE) %>%
  mutate(
    Date = as.Date(Date),
    value = as.numeric(value),
    Indicator = str_squish(Indicator),
    Country = str_squish(Country)
  )

# Data quality report
quality_report <- tibble(
  metric = c("rows_in_source", "rows_after_cleaning", "countries",
             "indicators", "missing_dates", "missing_values",
             "duplicate_rows"),
  value = c(
    nrow(raw_ebola),
    sum(complete.cases(raw_ebola[c("Date", "value", "Country", "Indicator")])),
    n_distinct(raw_ebola$Country, na.rm = TRUE),
    n_distinct(raw_ebola$Indicator, na.rm = TRUE),
    sum(is.na(raw_ebola$Date)),
    sum(is.na(raw_ebola$value)),
    sum(duplicated(raw_ebola[c("Indicator", "Country", "Date", "value")]))
  )
)

write_csv(quality_report, "outputs/data_quality_report.csv")

# Keep complete records
ebola <- raw_ebola %>%
  filter(!is.na(Date), !is.na(value),
         !is.na(Country), !is.na(Indicator))

# Country and indicator summary
country_summary <- ebola %>%
  group_by(Country, Indicator) %>%
  summarise(
    records = n(),
    minimum = min(value),
    maximum = max(value),
    average = mean(value),
    .groups = "drop"
  ) %>%
  arrange(desc(maximum))

write_csv(country_summary, "outputs/country_indicator_summary.csv")

# Select the three main outbreak countries
main_countries <- c("Guinea", "Liberia", "Sierra Leone")

# Cumulative cases
cases <- ebola %>%
  filter(
    Indicator == "Cumulative number of confirmed, probable and suspected Ebola cases",
    Country %in% main_countries
  ) %>%
  group_by(Date, Country) %>%
  summarise(value = max(value), .groups = "drop")

cases_plot <- ggplot(cases, aes(x = Date, y = value, color = Country)) +
  geom_line(linewidth = 1.1) +
  scale_color_manual(values = c(
    "Guinea" = "#E76F51",
    "Liberia" = "#E9C46A",
    "Sierra Leone" = "#219EBC"
  )) +
  scale_y_continuous(labels = comma) +
  labs(
    title = "Ebola Outbreak: Cumulative Cases",
    subtitle = "Confirmed, probable and suspected cases",
    x = "Date",
    y = "Cumulative cases",
    color = "Country",
    caption = "Source: WHO Ebola Response Roadmap Situation Reports"
  ) +
  theme_minimal(base_size = 13) +
  theme(legend.position = "bottom")

ggsave(
  "figures/cumulative_cases_trend.png",
  plot = cases_plot,
  width = 12,
  height = 7,
  dpi = 300
)

# Cumulative deaths
deaths <- ebola %>%
  filter(
    Indicator == "Cumulative number of confirmed, probable and suspected Ebola deaths",
    Country %in% main_countries
  ) %>%
  group_by(Date, Country) %>%
  summarise(value = max(value), .groups = "drop")

deaths_plot <- ggplot(deaths, aes(x = Date, y = value, color = Country)) +
  geom_line(linewidth = 1.1) +
  scale_color_manual(values = c(
    "Guinea" = "#E76F51",
    "Liberia" = "#E9C46A",
    "Sierra Leone" = "#219EBC"
  )) +
  scale_y_continuous(labels = comma) +
  labs(
    title = "Ebola Outbreak: Cumulative Deaths",
    subtitle = "Confirmed, probable and suspected deaths",
    x = "Date",
    y = "Cumulative deaths",
    color = "Country",
    caption = "Source: WHO Ebola Response Roadmap Situation Reports"
  ) +
  theme_minimal(base_size = 13) +
  theme(legend.position = "bottom")

ggsave(
  "figures/cumulative_deaths_trend.png",
  plot = deaths_plot,
  width = 12,
  height = 7,
  dpi = 300
)

# Latest reported values
latest <- ebola %>%
  group_by(Country, Indicator) %>%
  filter(Date == max(Date, na.rm = TRUE)) %>%
  slice_tail(n = 1) %>%
  ungroup() %>%
  arrange(desc(value))

write_csv(latest, "outputs/latest_reported_values.csv")

cat("Analysis complete. Review outputs/ and figures/.\n")
