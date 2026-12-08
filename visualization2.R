library(tidyverse)
library(dplyr)
library(ggplot2)


jv_data <- read_csv("data/pitcher_verlander.csv")

jv_data_vis2 <- jv_data %>% select(pitch_name, plate_x, plate_z, release_speed, stand)
jv_data_vis2 <- jv_data_vis2 %>% filter(plate_x != "NA", plate_z != "NA")


plot2 <- ggplot(jv_data_vis2, aes(x = plate_x, y = plate_z, color = release_speed)) + geom_point() + coord_equal() + geom_hline(yintercept = 0, color = "gray", linetype = "dashed") +
  facet_wrap(~pitch_name)+
  geom_rect(xmin = -0.83, xmax = 0.83, ymin = 1.5, ymax = 3.5, fill = NA, color = "red")+ 
  labs(x="Feet above ground ", y="Feet from center of home plate", title="Location of pitches compared to typical strike zone", color = "Release speed (mph)")+ theme_minimal()



ggsave("figures/visualization2.png", plot2, width = 10, height = 5)
