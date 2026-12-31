data("airquality")
head(airquality)
str(airquality)
colSums(is.na(airquality))
plot_data <- airquality[!is.na(airquality$Ozone), ]
nrow(plot_data)
plot_data$Month <- as.factor(plot_data$Month)
str(plot_data$Month)
head(plot_data$Month)
library(ggplot2)
ggplot(plot_data, aes(x = Ozone, y = Temp, color = Month)) +
  geom_point()
ggplot(plot_data, aes(x = Ozone, y = Temp, color = Month)) +
  geom_point() +
  scale_color_manual(values = c(
    "5" = "red",
    "6" = "green",
    "7" = "blue",
    "8" = "black",
    "9" = "orange"
  ))
ggplot(plot_data, aes(x = Ozone, y = Temp, color = Month)) +
  geom_point() +
  scale_color_manual(
    name = "Month",
    values = c(
      "5" = "red",
      "6" = "green",
      "7" = "blue",
      "8" = "black",
      "9" = "orange"
    ),
    labels = c("May", "June", "July", "August", "September")
  ) +
  labs(
    title = "Relationship Between Ozone and Temperature",
    x = "Ozone Level",
    y = "Temperature (°F)"
  ) +
  theme_minimal()
