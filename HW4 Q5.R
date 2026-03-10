library(dplyr)
library(tidyr)

library(lubridate)
load("C:/Users/hybaa/Desktop/preprint_growth.rda") #please change the path if needed

head(preprint_growth)
preprint_growth %>% filter(archive == "bioRxiv") %>%
  filter(count > 0) -> biorxiv_growth
preprints<-preprint_growth %>% filter(archive %in%
                                        c("bioRxiv", "arXiv q-bio", "PeerJ Preprints")) %>%filter(count > 0) %>%
  mutate(archive = factor(archive, levels = c("bioRxiv", "arXiv q-bio", "PeerJ Preprints")))
preprints_final <- filter(preprints, date == ymd("2017-01-01"))
1
ggplot(preprints) +
  aes(date, count, color = archive, fill = archive) +
  geom_line(size = 1) +
  scale_y_continuous(
    limits = c(0, 600), expand = c(0, 0),
    name = "preprints / month",
    sec.axis = dup_axis( #this part is for the second y axis
      breaks = preprints_final$count, #and we use the counts to position our labels
      labels = c("arXivq-bio", "PeerJPreprints", "bioRxiv"),
      name = NULL)
  ) +
  scale_x_date(name = "year",
               limits = c(min(biorxiv_growth$date), ymd("2017-01-01"))) +
  scale_color_manual(values = c("#0072b2", "#D55E00", "#009e73"),
                     name = NULL) +
  theme(legend.position = "none")
 
#Q5A
preprint_full <- preprint_growth %>% 
  drop_na() %>%
  filter(count > 0, year(date) > 2004)
head(preprint_full)

#Q5B
preprint_full %>% filter(archive %in% c("bioRxiv", "F1000Research"))

#Q5C
preprint_two <- preprint_full %>% filter(archive %in% c("bioRxiv", "F1000Research"))

ggplot(preprint_two) +
  aes(date, count, color = archive) +
  geom_line(size = 1) +
  scale_color_manual(values = c("bioRxiv" = "#7c6bea", "F1000Research" = "#fe8d6d")) +
  scale_x_date(name = "year") +
  scale_y_continuous(name = "preprints / month") 


#Q5D
ggplot(preprint_two) +
  aes(date, count, color = archive) +
  geom_line(size = 1) +
  scale_color_manual(values = c("bioRxiv" = "#7c6bea", "F1000Research" = "#fe8d6d")) +
  scale_x_date(name = "year") +
  scale_y_continuous(name = "preprints / month") +
  theme(legend.position = "right")

#Q5E
ggplot(preprint_two) +
  aes(date, count, color = archive) +
  geom_line(size = 1) +
  scale_color_manual(values = c("bioRxiv" = "#7c6bea", "F1000Research" = "#fe8d6d")) +
  scale_x_date(name = "year", limits = c(ymd("2014-02-01"), NA)) +
  scale_y_continuous(name = "preprints / month") +
  theme(legend.position = "right")
#Q5F
ggplot(preprint_two) +
  aes(date, count, color = archive) +
  geom_line(size = 1) +
  scale_color_manual(values = c("bioRxiv" = "#7c6bea", "F1000Research" = "#fe8d6d")) +
  scale_x_date(name = "year", limits = c(ymd("2014-02-01"), NA)) +
  scale_y_continuous(name = "preprints / month") +
  ggtitle("Preprint Counts") +
  theme(legend.position = "right")
