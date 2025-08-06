data %>%
  ggplot(aes(avg_bat_speed, wOBA, color = attack_direction_cat, label = last_name)) +
  geom_point(size = 2, alpha = 0.75) +
  geom_text_repel(color = "grey", show.legend = F) +
  facet_grid(contact_point ~ attack_angle_cat) +
  xlab("Bat Speed") +
  ylab("wOBA") +
  scale_y_continuous() +
  ggtitle("Swing Profiles with Bat Speed and wOBA") +
  labs(subtitle = "Bucketed by Attack Angle and Contact Point") +
  labs(caption = "Data Source: Baseball Savant   |   Time Period: 2025 Season through July 31") +
  theme(plot.caption = element_text(hjust = 0))

data %>%
  ggplot(aes(avg_bat_speed, wOBA, label = last_name)) +
  geom_point(color = "forestgreen", size = 2, alpha = 0.75) +
  geom_text_repel(color = "grey") +
  facet_grid(attack_angle_cat ~ attack_direction_cat) +
  xlab("Bat Speed") +
  ylab("wOBA") +
  scale_y_continuous() +
  ggtitle("Swing Profiles with Bat Speed and wOBA") +
  labs(subtitle = "Bucketed by Attack Angle and Contact Point") +
  labs(caption = "Data Source: Baseball Savant   |   Time Period: 2025 Season through July 31") +
  theme(plot.caption = element_text(hjust = 0))

