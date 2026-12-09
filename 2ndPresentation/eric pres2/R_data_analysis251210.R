library(tidyverse)
library(haven)
library(misty)
library(lme4)
library(lmerTest)
library(sjPlot)
library(patchwork)
library(effects)
library(gtsummary) # descriptives table
library(apaTables) #for correlation table
library(rmcorr)
library(interactions)
library(jtools)
library(performance)

setwd("C:/Users/there/OneDrive - Simon Fraser University (1sfu)/_Theresa/_manuscripts/2025/2. time to oneself in parents introversion MIDUS")

data <- read_csv("241203_data.csv")

# bring cortisol slope in a scale of the day (16 hrs on average between waking and bed)
data <- data %>% 
  mutate(cortslope2 = cortslope2 * 16)


# 1. multi-level models ----

## 1.1 main effects only time to oneself, studyday, and stressor exposure ----
model1a <- lmer(posaffect ~ 1 + timeoneself_within + timeoneself_pmean_c + 
                  studyday +stressorday + stress_pmean_c+
                  (1 + timeoneself_within | MRID), REML = TRUE, data = data)
summary(model1a)

model2a <- lmer(negaffect ~ 1 + timeoneself_within + timeoneself_pmean_c + 
                 studyday +stressorday + stress_pmean_c+
                 (1 + timeoneself_within | MRID), REML = TRUE, data = data)
summary(model2a)

model3a <- lmer(cortslope2 ~ 1 + timeoneself_within + timeoneself_pmean_c + 
                  studyday +stressorday + stress_pmean_c+
                  (1 + timeoneself_within | MRID), REML = TRUE, data = data)
summary(model3a)


# with all controls (sensitivity analysis)
model1ac <- lmer(posaffect ~ 1 + timeoneself_within + timeoneself_pmean_c + 
                   studyday + stressorday + stress_pmean_c+
                   age_c + sex + income_z + childinhh_numb_c + min_agechild_c+
                   (timeoneself_within | MRID), REML = TRUE, data = data)
summary(model1ac)

model2ac <- lmer(negaffect ~ 1 + timeoneself_within + timeoneself_pmean_c + 
                 studyday + stressorday + stress_pmean_c+
                   age_c + sex + income_z + childinhh_numb_c + min_agechild_c+
                 (timeoneself_within | MRID), REML = TRUE, data = data)
summary(model2ac)

model3ac <- lmer(cortslope2 ~ 1 + timeoneself_within + timeoneself_pmean_c + 
                  studyday + stressorday + stress_pmean_c+
                   age_c + sex + income_z + childinhh_numb_c + min_agechild_c+
                  medicine + shealth+
                 (timeoneself_within | MRID), REML = TRUE, data = data)
summary(model3ac)


## 1.2 all main effects ----
model1b <- lmer(posaffect ~ 1 + timeoneself_within + timeoneself_pmean_c + 
                  stressorday + stress_pmean_c+
                  neuro_c + extra_c + open_c + consc_c + agree_c + 
                  studyday +
                  (timeoneself_within | MRID), REML = TRUE, data = data)
summary(model1b)

model2b <- lmer(negaffect ~ 1 + timeoneself_within + timeoneself_pmean_c + 
                  stressorday + stress_pmean_c+
                 neuro_c + extra_c + open_c + consc_c + agree_c + 
                 studyday +
                 (timeoneself_within | MRID), REML = TRUE, data = data)
summary(model2b)

model3b <- lmer(cortslope2 ~ 1 + timeoneself_within + timeoneself_pmean_c + 
                  stressorday + stress_pmean_c+
                 neuro_c + extra_c + open_c + consc_c + agree_c + 
                 studyday +
                 (timeoneself_within | MRID), REML = TRUE, data = data)
summary(model3b)

# with all controls (sensitivity analysis)
model1bc <- lmer(negaffect ~ 1 + timeoneself_within + timeoneself_pmean_c + 
                   stressorday + stress_pmean_c+
                   neuro_c + extra_c + open_c + consc_c + agree_c + 
                   studyday + age_c + sex + income_z + childinhh_numb_c + min_agechild_c+
                   (timeoneself_within | MRID), REML = TRUE, data = data)
summary(model1bc)

model2bc <- lmer(negaffect ~ 1 + timeoneself_within + timeoneself_pmean_c + 
                   stressorday + stress_pmean_c+
                   neuro_c + extra_c + open_c + consc_c + agree_c + 
                  studyday + age_c + sex + income_z + childinhh_numb_c + min_agechild_c+
                  (timeoneself_within | MRID), REML = TRUE, data = data)
summary(model2bc)

model3bc <- lmer(cortslope2 ~ 1 + timeoneself_within + timeoneself_pmean_c + 
                   stressorday + stress_pmean_c+
                   neuro_c + extra_c + open_c + consc_c + agree_c + 
                  studyday + age_c + sex + income_z + childinhh_numb_c + min_agechild_c+
                  medicine + shealth+
                  (timeoneself_within | MRID), REML = TRUE, data = data)
summary(model3bc)

# testing assumptions
plot(check_heteroscedasticity(model1b)) # homogeneity of variance
plot(check_heteroscedasticity(model2b))
plot(check_heteroscedasticity(model3b))

plot(check_normality(model1b)) # normality of residuals
plot(check_normality(model2b))
plot(check_normality(model3b))

plot(check_collinearity(model1b)) # multi-collinearity
plot(check_collinearity(model2b))
plot(check_collinearity(model3b))

plot(check_outliers(model1b)) # influential observations
plot(check_outliers(model2b))
plot(check_outliers(model3b))

plot(check_predictions(model1b)) # posterior predictive check
plot(check_predictions(model2b))
plot(check_predictions(model3b))

plot(check_residuals(model1b)) # uniformity of residuals
plot(check_residuals(model2b))
plot(check_residuals(model3b))



## 1.3 interactions ----
model3c <- lmer(posaffect ~ 1 + timeoneself_within+
                  studyday +
                  timeoneself_within*neuro_c + 
                  timeoneself_within*extra_c + 
                  timeoneself_within*open_c + 
                  timeoneself_within*consc_c + 
                  timeoneself_within*agree_c + 
                  timeoneself_pmean_c + 
                  (timeoneself_within | MRID), REML = TRUE, data = data)
summary(model3c)

model1c <- lmer(negaffect ~ 1 + timeoneself_within+
                  timeoneself_within*neuro_c + 
                  timeoneself_within*extra_c + 
                  timeoneself_within*open_c + 
                  timeoneself_within*consc_c + 
                  timeoneself_within*agree_c + 
                  timeoneself_pmean_c + studyday + 
                  (timeoneself_within | MRID), REML = TRUE, data = data)
summary(model1c)


model2c <- lmer(cortslope2 ~ 1 + timeoneself_within+
                  timeoneself_within*neuro_c + 
                 timeoneself_within*extra_c + 
                 timeoneself_within*open_c + 
                 timeoneself_within*consc_c + 
                 timeoneself_within*agree_c + 
                  timeoneself_pmean_c + studyday + 
                 (1 + timeoneself_within | MRID), REML = TRUE, data = data)
summary(model2c)

# cortisol model with only moderating effect of neuroticism
model2c2 <- lmer(cortslope2 ~ 1 + timeoneself_within+
                  timeoneself_within*neuro_c + 
                   timeoneself_pmean_c + studyday + 
                  (1 + timeoneself_within | MRID), REML = TRUE, data = data)
summary(model2c2)


# with all controls (sensitivity analysis)
model3cc <- lmer(posaffect ~ 1 + timeoneself_within+
                   timeoneself_within*neuro_c + 
                   timeoneself_within*extra_c + 
                   timeoneself_within*open_c + 
                   timeoneself_within*consc_c + 
                   timeoneself_within*agree_c + 
                   timeoneself_pmean_c + studyday +
                   age_c + sex + income_z + childinhh_numb_c + min_agechild_c+
                   (timeoneself_within | MRID), REML = TRUE, data = data)
summary(model3cc)

model1cc <- lmer(negaffect ~ 1 + timeoneself_within+
                  timeoneself_within*neuro_c + 
                  timeoneself_within*extra_c + 
                  timeoneself_within*open_c + 
                  timeoneself_within*consc_c + 
                  timeoneself_within*agree_c + 
                  timeoneself_pmean_c + studyday +
                   age_c + sex + income_z + childinhh_numb_c + min_agechild_c+
                  (timeoneself_within | MRID), REML = TRUE, data = data)
summary(model1cc)

model2cc <- lmer(cortslope2 ~ 1 + timeoneself_within+
                  timeoneself_within*neuro_c + 
                  timeoneself_within*extra_c + 
                  timeoneself_within*open_c + 
                  timeoneself_within*consc_c + 
                  timeoneself_within*agree_c + 
                   timeoneself_pmean_c + studyday +
                   age_c + sex + income_z + childinhh_numb_c + min_agechild_c+
                   medicine + shealth+
                  (timeoneself_within | MRID), REML = TRUE, data = data)
summary(model2cc)

model2cc <- lmer(cortslope2 ~ 1 + timeoneself_within+
                   timeoneself_within*neuro_c + 
                   timeoneself_pmean_c + studyday +
                   age_c + sex + income_z + childinhh_numb_c + min_agechild_c+
                   medicine + shealth+
                   (timeoneself_within | MRID), REML = TRUE, data = data)
summary(model2cc)


## 1.4 simple slopes and regions of significance for interactions ----

# neuroticism and negative affect
simpleslopes1 <- sim_slopes(model1c, pred = "timeoneself_within", modx = "neuro_c", 
                            modx.values = c(-0.69,0.69),digits = 3)
simpleslopes1

# openness and negative affect
simpleslopes2 <- sim_slopes(model1c, pred = "timeoneself_within", modx = "open_c", 
                            modx.values = c(-0.51,0.51),digits = 3)
simpleslopes2

# neuroticism and cortisol
simpleslopes3 <- sim_slopes(model2c2, pred = "timeoneself_within", modx = "neuro_c", 
                            modx.values = c(-0.69,0.69),digits = 3)
simpleslopes3


# 2. output tables ----

table1 <- tab_model(model1b, model2b, show.se = TRUE, show.std = TRUE,show.ci = FALSE)
table1

table2 <- tab_model(model1c, model2c, show.se = TRUE, show.std = TRUE,show.ci = FALSE)
table2

table3 <- tab_model(model2c2, show.se = TRUE, show.std = TRUE,show.ci = FALSE)
table3


# 3. graphs ----

# 3.1 main effects of time to oneself ----

filtered_data <- data %>% filter(complete.cases(negaffect))
filtered_data <- filtered_data %>% filter(complete.cases(neuro_c))

p1 <- ggplot(data=filtered_data, aes(x=timeoneself_within, y=predict(model1b), group=factor(MRID), colour="gray60"), legend=FALSE) +
  geom_smooth(method=lm, se=FALSE, linewidth=.5, color="gray60") +
  geom_smooth(aes(group=1), method=lm, se=TRUE, linewidth=2, color="black") +
  labs(x="personal time (within-person centered)",  # Change x-axis label
       y="Negative Affect (0-4)") +
  theme_classic() 
p1

p3 <- ggplot(data=filtered_data, aes(x=timeoneself_within, y=predict(model3b), group=factor(MRID), colour="gray60"), legend=FALSE) +
  geom_smooth(method=lm, se=FALSE, linewidth=.5, color="gray60") +
  geom_smooth(aes(group=1), method=lm, se=TRUE, linewidth=2, color="black") +
  labs(x="Personal Time (within-person centered)",  # Change x-axis label
       y="Positive Affect (0-4)") +
  theme_classic() 
p3

filtered_data2 <- data %>% filter(complete.cases(cortslope2))
filtered_data2 <- filtered_data2 %>% filter(complete.cases(neuro_c))

p2 <- ggplot(data=filtered_data2, aes(x=timeoneself_within, y=predict(model2b), group=factor(MRID), colour="gray60"), legend=FALSE) +
  geom_smooth(method=lm, se=FALSE, linewidth=.5, color="gray60") +
  geom_smooth(aes(group=1), method=lm, se=TRUE, linewidth=2, color="black") +
  labs(x="personal time (within-person centered)",  # Change x-axis label
       y="Wake-Evening Cortisol Slope") +
  theme_classic() 
p2

fullplot1 <- p3 + p1 + p2 #side-by-side


final_plot1 <- fullplot1 +
  plot_annotation(
    tag_levels = "a",  # Automatically adds "(a)" and "(b)" as panel labels
    tag_prefix = "(", tag_suffix = ")"
  ) & 
  theme(plot.tag = element_text(hjust = -0.5, size = 12))  # Shift tags to the far left
final_plot1


ggsave(filename = "Figure1.png", plot = final_plot1, ,height=4,width=11) 



# 3.2 Interactions with personality ----

# Neuroticism and personal time for negative affect

# find out what the SD of neuroticism is
sd(filtered_data$neuro_c) # sd is 0.69

# get the predicted values for the simple slopes, inserting the interaction term and -1SD, 0 (= mean for centred variable), +1SD for the moderator (here: self perceived health)
ef1 <- effect(term="timeoneself_within:neuro_c", xlevels= list(neuro_c=c(-0.69,0.69)), mod=model1c)
efdata1<-as.data.frame(ef1) #convert the effects list to a data frame
efdata1 #print effects data frame
efdata1$neuro_c<-as.factor(efdata1$neuro_c) # make moderator into factor for plot

p1 <- ggplot(efdata1, aes(x = timeoneself_within, y = fit, linetype = neuro_c)) + 
  geom_line(size = 1.2) +
  geom_ribbon(aes(ymin = fit - se, ymax = fit + se), alpha = 0.3, fill = "gray70") + 
  scale_linetype_manual(
    name = "Neuroticism",
    values = c("dotted", "solid"),  # Line styles for low, average, high
    labels = c("Low", "High")) +
  labs(x = "personal time (within-person centered)", 
    y = "Negative Affect (0-4)" ) + 
  theme_classic() +
  theme(legend.position = "top" ) # Move legend to the top for clarity 
p1


# Openness and Tto for negative affect

# find out what the SD of openness is
sd(filtered_data$open_c  ) # sd is 0.51

# get the predicted values for the simple slopes, inserting the interaction term and -1SD, 0 (= mean for centred variable), +1SD for the moderator (here: self perceived health)
ef1 <- effect(term="timeoneself_within:open_c", xlevels= list(open_c=c(-0.51,0.51)), mod=model1c)
efdata1<-as.data.frame(ef1) #convert the effects list to a data frame
efdata1 #print effects data frame
efdata1$open_c<-as.factor(efdata1$open_c) # make moderator into factor for plot

p2 <- ggplot(efdata1, aes(x = timeoneself_within, y = fit, linetype = open_c)) + 
  geom_line(size = 1.2) +
  geom_ribbon(aes(ymin = fit - se, ymax = fit + se), alpha = 0.3, fill = "gray70") + 
  scale_linetype_manual(
    name = "Openness",
    values = c("dotted", "solid"),  # Line styles for low, average, high
    labels = c("Low", "High")) +
  labs(x = "personal time (within-person centered)", 
       y = "Negative Affect (0-4)" ) + 
  theme_classic() +
  theme(legend.position = "top" ) # Move legend to the top for clarity 
p2

# Neuroticism and Tto for cortisol slope

# find out what the SD of neuroticism is
sd(filtered_data$neuro_c) # sd is 0.69

# get the predicted values for the simple slopes, inserting the interaction term and -1SD, 0 (= mean for centred variable), +1SD for the moderator (here: self perceived health)
ef1 <- effect(term="timeoneself_within:neuro_c", xlevels= list(neuro_c=c(-0.69,0.69)), mod=model2c2)
efdata1<-as.data.frame(ef1) #convert the effects list to a data frame
efdata1 #print effects data frame
efdata1$neuro_c<-as.factor(efdata1$neuro_c) # make moderator into factor for plot

p3 <- ggplot(efdata1, aes(x = timeoneself_within, y = fit, linetype = neuro_c)) + 
  geom_line(size = 1.2) +
  geom_ribbon(aes(ymin = fit - se, ymax = fit + se), alpha = 0.3, fill = "gray70") + 
  scale_linetype_manual(
    name = "Neuroticism",
    values = c("dotted", "solid"),  # Line styles for low, average, high
    labels = c("Low",  "High")) +
  labs(x = "personal time (within-person centered)", 
       y = "Cortisol wake-evening slope" ) + 
  theme_classic() +
  theme(legend.position = "top" ) # Move legend to the top for clarity 
p3


fullplot2 <- p1 + p2 + p3 #side-by-side
#fullplot2 <- p1 / p2 # stacked

final_plot2 <- fullplot2 +
  plot_annotation(
    tag_levels = "a",  # Automatically adds "(a)" and "(b)" as panel labels
    tag_prefix = "(", tag_suffix = ")"
  ) & 
  theme(plot.tag = element_text(hjust = -0.5, size = 12))  # Shift tags to the far left
final_plot2


ggsave(filename = "Figure2.png", plot = final_plot2, ,height=4,width=12) 



