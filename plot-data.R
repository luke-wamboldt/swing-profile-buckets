data %>%
  ggplot(aes(avg_bat_speed, wOBA, color = contact_point, label = last_name)) +
  geom_point(size = 2, alpha = 0.75) +
  geom_text_repel(color = "grey", size = 3, show.legend = F) +
  facet_grid(attack_direction_cat ~ attack_angle_cat) +
  scale_y_continuous(limits = c(0.200, 0.500), breaks = seq(0.250, 0.450, 0.100),
                     labels = scales::number_format(accuracy = 0.001)) +
  scale_color_discrete(name = "Contact Point") +
  ggtitle("Swing Profiles with Bat Speed and wOBA") +
  labs(subtitle = "Batters Bucketed by Attack Angle and Attack Direction") +
  labs(caption = "Data Source: Baseball Savant   |   2025 Season through July 31   |   Min. 100 Tracked Balls In Play") +
  theme_fivethirtyeight() +
  theme(plot.caption = element_text(hjust = 0),
          axis.title = element_text()) +
  ylab("wOBA") +
  xlab("Bat Speed")

data %>%
  ggplot(aes(avg_bat_speed, wOBA, color = attack_angle_cat, label = last_name)) +
  geom_point(size = 2, show.legend = F) +
  geom_text_repel(color = "grey", size = 3, show.legend = F) +
  facet_grid(. ~ attack_angle_cat) +
  scale_y_continuous(limits = c(0.200, 0.475), breaks = seq(0.250, 0.450, 0.100),
                     labels = scales::number_format(accuracy = 0.001)) +
  ggtitle("Attack Angle with Bat Speed and wOBA") +
  labs(subtitle = "Batters Bucketed by Attack Angle") +
  labs(caption = "Data Source: Baseball Savant   |   2025 Season through July 31   |   Min. 100 Tracked Balls In Play") +
  theme_fivethirtyeight() +
  theme(plot.caption = element_text(hjust = 0),
        axis.title = element_text()) +
  ylab("wOBA") +
  xlab("Bat Speed")
