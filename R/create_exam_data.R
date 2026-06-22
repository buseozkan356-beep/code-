# This function creates your exam data file

# Library and function definition

library(tidyverse)
library(readxl)

# SET SEED VALUE: include the value of the SEED in your exam copy here: replace XXXX
###############################################################################
value_seed <- XXXX
###############################################################################

# Locations and sources

location = c("Africa", "Americas", "Asia", "Europe", "Oceania")
source <- c("google", "bing", "organic", "mail", "advertisement")

# sampling from months, location and sources

set.seed(value_seed)
exam_month <- sample(x = 1:6, size = 1, replace = FALSE)
exam_location <- sort(sample(location, size = 4, replace = FALSE))
exam_source <- c(sample(source[1:2], size = 1), source[3:5])

# Read the csv file with the data frame for the exam

webtraffic <- read.csv(here::here("data", "raw", "webtraffic.csv"))
webtraffic <- webtraffic |> 
  mutate(start_time = as_datetime(start_time))

###############################################################################
# Your exam data file is df_exam. The next lines of code create your
# data file. If your dataset is assigned to df_webtraffic and you set the value
# of value_seed, you don't have to change anything in the code. The default
# value of the function assumes that the data frame is "webtraffic".
###############################################################################

df_exam <- webtraffic |> 
  filter(month(start_time) %in% exam_month & location %in% exam_location & source %in% exam_source)


#### Potential mistakes:
# You didn't include a value for value_seed or a wrong value for the seed.
# Your exam set will not (always) list the outcome of your code.
# As you didn't include a value for value_seed/included the wrong value
# your data frame is different from the data frame used to create your exam set.
# Rerun the code with the correct value for value_seed.

# An error on line 26 or 36: check if you assigned the imported dataset to
# webtraffic (line 25). If that is not the case, check the code.

# on line 26: webtraffic |> webtraffic |> ...
# If you assigned the imported file to a different name, you'll have to change
# that line and use webtraffic |> [your file name] |> ...

# on line 34: df_exam <- webtraffic
# In case you imported the dataset webtraffic and assigned it to a different
# name, you have to replace webtraffic on line 34 with the name you used.
