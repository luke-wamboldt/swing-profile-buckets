swing_tilt_quantile <- quantile(bat_tracking$swing_tilt, probs = c(1/3, 2/3))
attack_angle_quantile <- quantile(bat_tracking$attack_angle, probs = c(1/3, 2/3))
contact_point_quantile <- quantile(bat_tracking$avg_intercept_y_vs_batter, probs = c(1/3, 2/3))
bat_speed_quantile <- quantile(bat_tracking$avg_bat_speed, probs = c(1/3, 2/3))
attack_direction_quantile <- quantile(bat_tracking$attack_direction, probs = c(1/3, 2/3))

bat_tracking_100 <- bat_tracking %>%
  filter(competitive_swings >= 100)

ind <- match(bat_tracking_100$id, xstats$player_id)

data <- bat_tracking_100 %>%
  select(name, avg_bat_speed, swing_tilt, attack_angle, attack_direction, avg_intercept_y_vs_batter) %>%
  mutate(wOBA = round(xstats$woba[ind], 3), xwOBA = round(xstats$est_woba[ind], 3)) %>%
  mutate(swing_tilt_cat = ifelse(swing_tilt > max(swing_tilt_quantile), "Steep Swing Path Tilt",
                                 ifelse(swing_tilt < min(swing_tilt_quantile), "Flat Swing Path Tilt",
                                 "Average Swing Path Tilt")),
         attack_angle_cat = ifelse(attack_angle > max(attack_angle_quantile), "Steep Attack Angle",
                                     ifelse(attack_angle < min(attack_angle_quantile), "Flat Attack Angle",
                                   "Average Attack Angle")),
         attack_direction_cat = ifelse(attack_direction > max(attack_direction_quantile), "Oppo",
                                       ifelse(attack_direction < min(attack_direction_quantile), "Pull",
                                              "Middle")),
         contact_point = ifelse(avg_intercept_y_vs_batter > max(contact_point_quantile), "Out Front",
                                    ifelse(avg_intercept_y_vs_batter < min(contact_point_quantile), "Deep", "Middle")),
         bat_speed = ifelse(avg_bat_speed > max(bat_speed_quantile), "Fast",
                            ifelse(avg_bat_speed < min(bat_speed_quantile), "Slow", "Average")))

data <- data %>%
  separate_wider_delim(name, delim = ",", names = c("last_name", "first_name"))

data$swing_tilt_cat <- factor(data$swing_tilt_cat, levels = c("Steep Swing Path Tilt", "Average Swing Path Tilt", "Flat Swing Path Tilt"))
data$attack_angle_cat <- factor(data$attack_angle_cat, levels = c("Steep Attack Angle", "Average Attack Angle", "Flat Attack Angle"))
data$contact_point <- factor(data$contact_point, levels = c("Out Front", "Middle", "Deep"))
data$attack_direction_cat <- factor(data$attack_direction_cat, levels = c("Pull", "Middle", "Oppo"))
