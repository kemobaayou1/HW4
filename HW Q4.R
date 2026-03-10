library(ggplot2)
cars93 <- MASS::Cars93

#4A. lm
ggplot(cars93, aes(x = Price, y = Fuel.tank.capacity)) +
  geom_point(color = "grey60") +
  geom_smooth(se = FALSE, method = "lm", formula = y ~ x, color = "#0072B2") +
  scale_x_continuous(name = "price (USD)", breaks = c(20, 40, 60),
                     labels = c("$20,000", "$40,000", "$60,000")) +
  scale_y_continuous(name = "fuel-tank capacity\n(US gallons)")

#4A glm
ggplot(cars93, aes(x = Price, y = Fuel.tank.capacity)) +
  geom_point(color = "grey60") +
  geom_smooth(se = FALSE, method = "glm", formula = y ~ x, color = "#0072B2") +
  scale_x_continuous(name = "price (USD)", breaks = c(20, 40, 60),
                     labels = c("$20,000", "$40,000", "$60,000")) +
  scale_y_continuous(name = "fuel-tank capacity\n(US gallons)")

#4A gam
ggplot(cars93, aes(x = Price, y = Fuel.tank.capacity)) +
  geom_point(color = "grey60") +
  geom_smooth(se = FALSE, method = "gam", formula = y ~ s(x), color = "#0072B2") +
  scale_x_continuous(name = "price (USD)", breaks = c(20, 40, 60),
                     labels = c("$20,000", "$40,000", "$60,000")) +
  scale_y_continuous(name = "fuel-tank capacity\n(US gallons)")


#4B lm
ggplot(cars93, aes(x = Price, y = Fuel.tank.capacity)) +
  geom_point(color = "grey60") +
  geom_smooth(se = TRUE, method = "lm", formula = y ~ x, color = "#0072B2") +
  scale_x_continuous(name = "price (USD)", breaks = c(20, 40, 60),
                     labels = c("$20,000", "$40,000", "$60,000")) +
  scale_y_continuous(name = "fuel-tank capacity\n(US gallons)")
#4B glm
ggplot(cars93, aes(x = Price, y = Fuel.tank.capacity)) +
  geom_point(color = "grey60") +
  geom_smooth(se = TRUE, method = "glm", formula = y ~ x, color = "#0072B2") +
  scale_x_continuous(name = "price (USD)", breaks = c(20, 40, 60),
                     labels = c("$20,000", "$40,000", "$60,000")) +
  scale_y_continuous(name = "fuel-tank capacity\n(US gallons)")

#4B gam
ggplot(cars93, aes(x = Price, y = Fuel.tank.capacity)) +
  geom_point(color = "grey60") +
  geom_smooth(se = TRUE, method = "gam", formula = y ~ s(x), color = "#0072B2") +
  scale_x_continuous(name = "price (USD)", breaks = c(20, 40, 60),
                     labels = c("$20,000", "$40,000", "$60,000")) +
  scale_y_continuous(name = "fuel-tank capacity\n(US gallons)")


#4C lm - green
ggplot(cars93, aes(x = Price, y = Fuel.tank.capacity)) +
  geom_point(color = "grey60") +
  geom_smooth(se = TRUE, method = "lm", formula = y ~ x, color = "#8fe388") +
  scale_x_continuous(name = "price (USD)", breaks = c(20, 40, 60),
                     labels = c("$20,000", "$40,000", "$60,000")) +
  scale_y_continuous(name = "fuel-tank capacity\n(US gallons)")

#4C glm - orange
ggplot(cars93, aes(x = Price, y = Fuel.tank.capacity)) +
  geom_point(color = "grey60") +
  geom_smooth(se = TRUE, method = "glm", formula = y ~ x, color = "#fe8d6d") +
  scale_x_continuous(name = "price (USD)", breaks = c(20, 40, 60),
                     labels = c("$20,000", "$40,000", "$60,000")) +
  scale_y_continuous(name = "fuel-tank capacity\n(US gallons)")

#4C gam - purple
ggplot(cars93, aes(x = Price, y = Fuel.tank.capacity)) +
  geom_point(color = "grey60") +
  geom_smooth(se = TRUE, method = "gam", formula = y ~ s(x), color = "#7c6bea") +
  scale_x_continuous(name = "price (USD)", breaks = c(20, 40, 60),
                     labels = c("$20,000", "$40,000", "$60,000")) +
  scale_y_continuous(name = "fuel-tank capacity\n(US gallons)")


#4D lm - title
ggplot(cars93, aes(x = Price, y = Fuel.tank.capacity)) +
  geom_point(color = "grey60") +
  geom_smooth(se = TRUE, method = "lm", formula = y ~ x, color = "#8fe388") +
  scale_x_continuous(name = "price (USD)", breaks = c(20, 40, 60),
                     labels = c("$20,000", "$40,000", "$60,000")) +
  scale_y_continuous(name = "fuel-tank capacity\n(US gallons)") +
  ggtitle("Linear Model (lm)")
 
#4E theme font size 
ggplot(cars93, aes(x = Price, y = Fuel.tank.capacity)) +
  geom_point(color = "grey60") +
  geom_smooth(se = TRUE, method = "lm", formula = y ~ x, color = "#8fe388") +
  scale_x_continuous(name = "price (USD)", breaks = c(20, 40, 60),
                     labels = c("$20,000", "$40,000", "$60,000")) +
  scale_y_continuous(name = "fuel-tank capacity\n(US gallons)") +
  ggtitle("Linear Model (lm)") +
  theme(plot.title = element_text(size = 14, color = "#8fe388"))



