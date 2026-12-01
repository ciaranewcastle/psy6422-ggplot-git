library(ggplot2)
library(dplyr)

# Load the iris dataset
data(iris)

# Create a scatter plot of petal length vs. petal width, coloured by species
ggplot(data = iris, aes(x = Petal.Width, y = Petal.Length, color = Species)) +
  geom_point() +
  labs(
    title = "Iris Petal Dimensions by Species",
    x = "Petal Width (cm)",
    y = "Petal Length (cm)"
  ) +
  theme_minimal()


ggplot(data = iris, aes(x = Petal.Width, y = Petal.Length, color = Species)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  scale_color_brewer(palette = "Dark2") +
  labs(
    title = "Iris Petal Dimensions by Species",
    subtitle = "Exploring the relationship between petal width and length across three iris species",
    x = "Petal Width (cm)",
    y = "Petal Length (cm)",
    color = "Species"
  ) +
  theme_light()