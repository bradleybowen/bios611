library(tidyverse)
library(Rtsne)

jv_data <- read_csv("data/pitcher_verlander.csv")

k_abs <- jv_data %>%
  filter(events %in% c("strikeout","strikeout_double_play")) %>% distinct(game_date, game_pk, at_bat_number, batter)

k_seqs <- k_abs %>% inner_join(jv_data, by= c("game_date", "game_pk","at_bat_number" ,"batter"))

k_seqs <- k_seqs %>% filter(!is.na(pitch_name)) %>% arrange(game_date, game_pk, at_bat_number, pitch_number) %>%
  group_by(game_date, game_pk, at_bat_number) %>% mutate(pitch_in_ab = row_number() ) %>% ungroup()

#ADAPTED CLASS CODE :)

k_seqs <- k_seqs %>%
  mutate(vert = case_when(zone %in% c(1,2,3) ~ "U", zone %in% c(4,5,6)~ "M", zone %in% c(7,8,9) ~ "D", zone %in% c(11,12)~ "H",zone %in% c(13,14)~ "L"))

k_seqs <- k_seqs %>%
  mutate(horiz = case_when(plate_x < 0 ~ "I", plate_x >= 0 ~ "O"))

k_seqs <- k_seqs %>%
  mutate(pitch_type = case_when(pitch_name == "4-Seam Fastball" ~ "F", pitch_name == "Slider" ~ "S", pitch_name == "Sweeper" ~ "W", pitch_name == "Curveball" ~ "C",pitch_name == "Changeup" ~ "P"),
    pitch_code = paste0(pitch_type,vert,horiz))


k_strings <- k_seqs %>%  group_by(game_date, game_pk, at_bat_number, batter) %>% summarize(sequence = paste(pitch_code, collapse = ""),n_pitches = n(),
    .groups = "drop")

distances <- adist(k_strings$sequence) 
n <- nrow(distances)
perp <- max(2, min(30, floor((n - 1) / 3)))

set.seed(360)

tsne_out <- Rtsne(as.matrix(distances), is_distance = TRUE, perplexity = perp, check_duplicates = FALSE)

tsne_df <- tibble(x = tsne_out$Y[,1], y = tsne_out$Y[,2], sequence = k_strings$sequence, n_pitches = k_strings$n_pitches)

km <- kmeans(tsne_out$Y, centers = 3, nstart = 25)

tsne_df$cluster <- factor(km$cluster)

k_strings$cluster <- factor(km$cluster)

tsne_df <- tsne_df %>%mutate(label_vjust = if_else(row_number() %% 11 == 0, -1, 2))

tsne_final_vis <- ggplot(tsne_df, aes(x = x, y = y, label = sequence)) + geom_point(size = 3) + geom_text(aes(vjust = label_vjust), size = 2) +
  labs(x = "t-SNE dimension 1",y = "t-SNE dimension 2", title = "Justin Verlander pitch sequences for strikeouts" )+ 
 xlim(-35, 35) +
 ylim(-25, 25) +
  theme_minimal()

ggsave("figures/visualization5.png", tsne_final_vis, width=7, height =5)

