library(tidyverse)
library(lubridate)

station_data <- read.csv("data-raw/Pulliam_Airport_Weather_Station.csv")

current <- ymd('2015-01-01')
end <- ymd('2019-12-31')

Flagstaff_Weather <- station_data %>%
  select(DATE, PRCP, SNOW, TMAX, TMIN) %>%
  filter(DATE < end & DATE > current) %>%
  drop_na()

usethis::use_data(Flagstaff_Weather)

