## ----libraries----------------------------------------------------------------
library(readxl)
library(naniar)
library(dplyr)
library(gtsummary)
library(survival)
library(ggplot2)
library(cmprsk)
library(ggsurvfit)
library(here)
library(flextable)



## ----data load and cleaning---------------------------------------------------

# Example of how to set your working directory:
# setwd("/Users/samanthamalek/School/SPH719/SPH719-Project")

df <- read_excel("ProjectC.xlsx")
knitr::purl("load-data.Rmd", output = "load-data.R")

# Classify patients according to timing of first VTE
df <- df %>%
  mutate(
    vte_timing = case_when(
      Vte_status == 0 ~ "No VTE",
      Vte_status == 1 & Time_vte <= 3 ~ "Early VTE",
      Vte_status == 1 & Time_vte > 3 ~ "Late VTE",
      TRUE ~ NA_character_
    ),
    vte_timing = factor(
      vte_timing,
      levels = c("No VTE", "Early VTE", "Late VTE")
    )
  )

