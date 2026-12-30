# Ebola Outbreak Data Analysis
# Run from this project directory: source("analysis.R")
# Required packages: tidyverse, lubridate, scales

library(tidyverse)
library(lubridate)
library(scales)

dir.create("outputs", showWarnings = FALSE)
dir.create("figures", showWarnings = FALSE)

ebola <- read_csvraw_ebola <- read_csv("data/ebola_data.csv", show_col_types = FALSE) %>%
  mutate(
    Date = as.Date(Date),
    value = as.numeric(value),
    Indicator = str_squish(Indicator),
    Country = str_squish(Country)
  )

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

ebola <- raw_ebola %>%
  filter(!is.na(Date), !is.na(value),
         !is.na(Country), !is.na(Indicator))
write_csv(quality_report, "outputs/data_quality_report.csv")

country_summary <- ebola %>%
  group_by(Country, Indicator) %>%
  summarise(records = n(), minimum = min(value), maximum = max(value),
            average = mean(value), .groups = "drop") %>%
  arrange(desc(maximum))
write_csv(country_summary, "outputs/country_indicator_summary.csv")

case_pattern <- "cases$"
cases <- ebola %>%
  filter(str_detect(str_to_lower(Indicator), case_pattern),
         str_detect(str_to_lower(Indicator), "cumulative")) %>%
  group_by(Date, Country, Indicator) %>%
  summarise(value = max(value), .groups = "drop")

p1 <- ggplot(cases, aes(Date, value, color = Country)) +
  geom_line(linewidth = 0.8, na.rm = TRUE) +
  facet_wrap(~Indicator, scales = "free_y") +
  scale_y_continuous(labels = comma) +
  labs(title = "Reported cumulative Ebola cases over time",
       subtitle = "Separate indicator series; values are not added together",
       x = NULL, y = "Reported cumulative cases", color = "Country") +
  theme_minimal()
ggsave("figures/cumulative_cases_trend.png", p1, width = 11, height = 7, dpi = 300)

latest <- ebola %>%
  group_by(Country, Indicator) %>%
  filter(Date == max(Date, na.rm = TRUE)) %>%
  slice_tail(n = 1) %>%
  ungroup() %>%
  arrange(desc(value))
write_csv(latest, "outputs/latest_reported_values.csv")

cat("Analysis complete. Review outputs/ and figures/.\n")
