library(dplyr)
library(tidyverse)
library(ggplot2)
library(ggthemes)
library(ggrepel)
library(scales)

setwd("/Users/lukewamboldt/Desktop/R-Projects/Baseball-Projects/swing-profile-buckets")

bat_tracking <- read.csv("data/bat-tracking-swing-path.csv")
xstats <- read.csv("data/expected-stats.csv")