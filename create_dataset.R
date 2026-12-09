## Dataset Cleaning & Setup
## Project 4
## The purpose of this file is to clean the raw data we are using for our analysis, and generate sample dataframes that will be loaded into Tableau for further processing
## -----------

# Load external libraries
# Run the commented commands in the Console window if these packages aren't installed on your PC
library(arrow)  # install.packages("arrow")
library(dplyr)  # install.packages("dplyr")

raw_files_prefix <- "Combined_Flights"

# Load all of the raw datasets 
# Uses the .parquet files instead as they are significantly smaller than their .csv counterparts (a couple hundred MBs versus 1+GB/file)
df_2018 <- arrow::read_parquet(paste0(raw_files_prefix, "_2018", ".parquet"))
df_2019 <- arrow::read_parquet(paste0(raw_files_prefix, "_2019", ".parquet"))
df_2020 <- arrow::read_parquet(paste0(raw_files_prefix, "_2020", ".parquet"))
df_2021 <- arrow::read_parquet(paste0(raw_files_prefix, "_2021", ".parquet"))
df_2022 <- arrow::read_parquet(paste0(raw_files_prefix, "_2022", ".parquet"))

# Define the size of our datasets, and ensure the amt. of rows taken per dataset is proportional
TOTAL_SIZE <- 1000000

### PART 1: All delayed flights

# Filter each raw df to only keep flights that are delayed
delayed_2018 <- df_2018[df_2018$DepDelay > 0,]
delayed_2019 <- df_2019[df_2019$DepDelay > 0,]
delayed_2020 <- df_2020[df_2020$DepDelay > 0,]
delayed_2021 <- df_2021[df_2021$DepDelay > 0,]
delayed_2022 <- df_2022[df_2022$DepDelay > 0,]

# Grab a random sample from each raw dataset based on the pre-defined proportion
combined_delayed <- TOTAL_SIZE / (nrow(delayed_2018) + nrow(delayed_2019) + nrow(delayed_2020) + nrow(delayed_2021) + nrow(delayed_2022))

delayed_2018 <- delayed_2018 %>% dplyr::slice_sample(prop=combined_delayed)
delayed_2019 <- delayed_2019 %>% dplyr::slice_sample(prop=combined_delayed)
delayed_2020 <- delayed_2020 %>% dplyr::slice_sample(prop=combined_delayed)
delayed_2021 <- delayed_2021 %>% dplyr::slice_sample(prop=combined_delayed)
delayed_2022 <- delayed_2022 %>% dplyr::slice_sample(prop=combined_delayed)

# Stack/Combine the yearly dfs into one singular dataframe
delayed_df <- dplyr::bind_rows(delayed_2018, delayed_2019, delayed_2020, delayed_2021, delayed_2022)

### PART 2: Random sampling from the raw dataframes

# Grab a random sample from each raw dataset based on the pre-defined proportion
combined_prop <- TOTAL_SIZE / (nrow(df_2018) + nrow(df_2019) + nrow(df_2020) + nrow(df_2021) + nrow(df_2022))

sample_2018 <- df_2018 %>% dplyr::slice_sample(prop=combined_prop)
sample_2019 <- df_2019 %>% dplyr::slice_sample(prop=combined_prop)
sample_2020 <- df_2020 %>% dplyr::slice_sample(prop=combined_prop)
sample_2021 <- df_2021 %>% dplyr::slice_sample(prop=combined_prop)
sample_2022 <- df_2022 %>% dplyr::slice_sample(prop=combined_prop)

# Stack/Combine the yearly dfs into one singular dataframe
rand_df <- dplyr::bind_rows(sample_2018, sample_2019, sample_2020, sample_2021, sample_2022)

### EXPORTING
# Save both datasets into the same directory of this file
write.csv(delayed_df, "./delayed_df.csv", row.names = FALSE)
write.csv(rand_df, "./rand_df.csv", row.names = FALSE)