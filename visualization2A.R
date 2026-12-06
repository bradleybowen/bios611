library(tidyverse)
library(dplyr)
library(ggplot2)

jv_data <- read_csv("data/pitcher_verlander.csv")

jv_data_vis2a <- jv_data %>% select(pitch_name, plate_x, plate_z, release_speed, stand)
jv_data_vis2a <- jv_data_vis2a %>% filter(plate_x != "NA", plate_z != "NA")


plot2a <- ggplot(jv_data_vis2a, aes(x = plate_x, y = plate_z, color = release_speed)) + geom_point() + coord_equal() + geom_hline(yintercept = 0, color = "gray", linetype = "dashed") +
  facet_wrap(~pitch_name)+
  geom_rect(xmin = -0.83, xmax = 0.83, ymin = 1.5, ymax = 3.5, fill = NA, color = "red")+ # linetype = "dashed"
  labs(x="Vertical above ground (inches)", y="horizontal (inches)", title="Pitch movement profiles for JV")+ theme_minimal()

plot2a


jv_data <- read_csv("data/pitcher_verlander.csv")

jv_data_vis2 <- jv_data %>% select(pitch_name, pfx_x, pfx_z)
jv_data_vis2 <- jv_data %>% filter(pfx_x != "NA", pfx_z != "NA")


plot2 <- ggplot(jv_data_vis2, aes(x = pfx_x, y = pfx_z, color = pitch_name)) + geom_point() + coord_equal() + geom_hline(yintercept = 0, color = "gray", linetype = "dashed") +
  geom_vline(xintercept = 0, color = "gray",  linetype = "dashed")+ 
  labs(x="horizontal movement (inches)", y="vertical movement (inches)", title="Pitch movement profiles for JV")
