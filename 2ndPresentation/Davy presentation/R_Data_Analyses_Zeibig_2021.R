############################################################################################################
##Syntax for the following manuscript: 
##Title: Efficacy of a Transdiagnostic Group Exercise Intervention for Outpatients with Various Psychiatric Disorders: A Randomized Controlled Trial
##Authors: Johanna-Marie Zeibig , Britta-Andrea Seiffer, Gorden Sudeck, Inka Rösel, Martin Hautzinger, Sebastian Wolf
##
##This is the R script used to generate reported results in this publication
##
##Contact Person: johanna-marie.zeibig@uni-tuebingen.de
############################################################################################################

############################################################################################################
### preparation: libraries & data
############################################################################################################

## load libraries
library(foreign) # read spss
library(psych) # descriptives
library(lme4) # linear mixed models
library(lmerTest) # tests in linear mixed models
library(tidyr) # for gather
library(sjPlot) # plots assumptions of the models
library(EMAtools)  # for lme-dscore
library(emmeans) # marginal means
library(lm.beta) # standardization of beta for regression


## select folder
setwd("C:/Users/Johanna Zeibig/Nextcloud/Exercise and Mental Health/02_Publikationen/Paper/RCT_Johanna/0_Statistik/1_Data")
## read data
dat_wide <- read.spss("Data_Main.sav", to.data.frame=TRUE, header = TRUE)

### datasets with selected groups
# dat_wide_ig <- read.spss("Data_ig.sav", to.data.frame=TRUE, header = TRUE) # data set with intervention group only
# dat_wide_cg <- read.spss("Data_cg.sav", to.data.frame=TRUE, header = TRUE) # dataset with control group only
# dat_wide_d <- read.spss("Data_d.sav", to.data.frame=TRUE, header = TRUE) # full data set only with depressive patients (incl those who have comorbid anxiety disorders)

### datasets without dropouts
# dat_wide <- dat_wide <- read.spss("Data_sens.sav", to.data.frame=TRUE, header = TRUE) # without dropouts
# dat_wide_d <- dat_wide <- read.spss("Data_sens_d.sav", to.data.frame=TRUE, header = TRUE) # without dropouts

### datasets without potential outliers
# dat_wide <- read.spss("Data_out_SCL.sav", to.data.frame=TRUE, header = TRUE) # without outliers in SCL
# dat_wide <- read.spss("Data_out_PSQI.sav", to.data.frame=TRUE, header = TRUE) # without outliers in PSQI


head(dat_wide) # Obtain the first several rows of a matrix or data frame
str(dat_wide) # Compactly display the internal structure of an R object

## define NA
dat_wide[dat_wide == 888] <- NA
# dat_wide_d[dat_wide == 888] <- NA
# dat_wide_ig[dat_wide == 888] <- NA
# dat_wide_cg[dat_wide == 888] <- NA

############################################################################################################
######### Data analysis: Baseline differences bestween groups ################
############################################################################################################

## Reproduces results display in table 2

### Age
describeBy(dat_wide$Age, dat_wide$Condition, mat = TRUE) 
t.test(dat_wide$Age[dat_wide$Condition=="Experimental"], dat_wide$Age[dat_wide$Condition=="Control"])

### global sleep quality
describeBy(dat_wide$PSQI_global_pre, dat_wide$Condition, mat = TRUE,na.rm=T) #na.rm = T because one person has missing data at pre
t.test(dat_wide$PSQI_global_pre[dat_wide$Condition=="Experimental"], dat_wide$PSQI_global_pre[dat_wide$Condition=="Control"], na.rm = TRUE)

### GSI
describeBy(dat_wide$GSI_SCL_pre, dat_wide$Condition, mat = TRUE) 
t.test(dat_wide$GSI_SCL_pre[dat_wide$Condition=="Experimental"], dat_wide$GSI_SCL_pre[dat_wide$Condition=="Control"])

### sex (female)
tab_fem=table(dat_wide$Female, dat_wide$Condition)
tab_fem
prop.table(tab_fem, 2)
chisq.test(tab_fem, correct=F)

### relationship
tab_rel=table(dat_wide$Partnered, dat_wide$Condition)
tab_rel
prop.table(tab_rel, 2)
chisq.test(tab_rel, correct=F)

### highschool
tab_a=table(dat_wide$A_level, dat_wide$Condition)
tab_a
prop.table(tab_a, 2)
chisq.test(tab_a, correct=F)

### employment
tab_emp=table(dat_wide$Employment, dat_wide$Condition)
tab_emp
prop.table(tab_emp, 2)
fisher.test(tab_emp)

### diagnosis
tab_diag=table(dat_wide$Diagnosis_category_pre, dat_wide$Condition)
tab_diag
prop.table(tab_diag, 2)
fisher.test(tab_diag) 

### clinically raised symptoms
tab_imp=table(dat_wide$impaired, dat_wide$Condition)
tab_imp
prop.table(tab_imp, 2)
fisher.test(tab_imp)

### raised depression and anxiety and insomnia
tab_das=table(dat_wide$case_DEPR_ANX_SLEEP, dat_wide$Condition)
tab_das
prop.table(tab_das, 2)
chisq.test(tab_das, correct=F)

### medication
tab_medi=table(dat_wide$Medication, dat_wide$Condition)
tab_medi
prop.table(tab_medi, 2)
chisq.test(tab_medi, correct=F)

### dropout
tab_drop=table(dat_wide$Dropout, dat_wide$Condition)
tab_drop
prop.table(tab_drop, 2)
chisq.test(tab_drop, correct=F)

### treatment change
tab_treat=table(dat_wide$Treatment_change, dat_wide$Condition)
tab_treat
prop.table(tab_treat, 2)
fisher.test(tab_treat)

### Responder
tab_res=table(dat_wide$responder, dat_wide$Condition)
tab_res
prop.table(tab_res, 2)
chisq.test(tab_res, correct=F)

############################################################################################################
########### comparison completers vs. non-completers ################
############################################################################################################

## Reproduces results display in S1 (supplementary material)

### Age
describeBy(dat_wide$Age, dat_wide$Dropout, mat = TRUE)
t.test(dat_wide$Age[dat_wide$Dropout=="Completer"], dat_wide$Age[dat_wide$Dropout=="Dropout"])

### global sleep quality
describeBy(dat_wide$PSQI_global_pre, dat_wide$Dropout, mat = TRUE,na.rm=T) #na.rm = T because one person has missing data at pre
t.test(dat_wide$PSQI_global_pre[dat_wide$Dropout=="Completer"], dat_wide$PSQI_global_pre[dat_wide$Dropout=="Dropout"])

### GSI
describeBy(dat_wide$GSI_SCL_pre, dat_wide$Dropout, mat = TRUE)
t.test(dat_wide$GSI_SCL_pre[dat_wide$Dropout=="Completer"], dat_wide$GSI_SCL_pre[dat_wide$Dropout=="Dropout"])

### sex (female)
tab_fem=table(dat_wide$Female, dat_wide$Dropout)
tab_fem
prop.table(tab_fem, 2)
chisq.test(tab_fem, correct=F)

### relationship
tab_rel=table(dat_wide$Partnered, dat_wide$Dropout)
tab_rel
prop.table(tab_rel, 2)
chisq.test(tab_rel, correct=F)

### highschool
tab_a=table(dat_wide$A_level, dat_wide$Dropout)
tab_a
prop.table(tab_a, 2)
fisher.test(tab_a) 

### employment
tab_ap=table(dat_wide$Employment, dat_wide$Dropout)
tab_ap
prop.table(tab_ap, 2)
fisher.test(tab_ap)

### diagnosis
tab_diag=table(dat_wide$Diagnosis_category_pre, dat_wide$Dropout)
tab_diag
prop.table(tab_diag, 2)
fisher.test(tab_diag)

### clinically raised symptoms
tab_imp=table(dat_wide$impaired, dat_wide$Dropout)
tab_imp
prop.table(tab_imp, 2)
fisher.test(tab_imp)

### raised depression and anxiety and insomnia
tab_das=table(dat_wide$case_DEPR_ANX_SLEEP, dat_wide$Dropout)
tab_das
prop.table(tab_das, 2)
chisq.test(tab_das, correct=F)

###medication
tab_medi=table(dat_wide$Medication, dat_wide$Dropout)
tab_medi
prop.table(tab_medi, 2)
chisq.test(tab_medi, correct = F)


############################################################################################################
######## primary outcomes (outlier analyses and sensitivity analyses) ################
############################################################################################################

## Reproduces results display in Table 3 and Table S2, Table S4 (Supplementary Material)

### SCL-90
#### GSI
dat_long <- gather(dat_wide, MZ, GSI, GSI_SCL_pre:GSI_SCL_post, factor_key=TRUE) # transform to long format
gsi.lmer <- lmer(GSI ~ MZ * Condition + (1 | ID), dat_long, REML = FALSE) # model

##### assumptions
plot_model(gsi.lmer, type='diag') #checks all assumptions (visual inspection)
# all assumptions seem to be fulfilled

##### test statistic
summary(gsi.lmer) # results
anova(gsi.lmer) # results with f-statistic
confint(gsi.lmer) # confident intervals


##### cohen's d (post effects)

###### counting N

####### experimental group

table(dat_wide$Dropout[dat_wide$Condition=="Experimental"])

####### control group

table(dat_wide$Dropout[dat_wide$Condition=="Control"])

emmeans(gsi.lmer, "Condition", "MZ") # marginal means


###### calculating SD out of SE

####### intervention group
######## pre-assessment
sd.eg.pre <- 0.0985 * sqrt(36)
#sd.eg.pre <- 0.0832 * sqrt(32) # without outliers
# sd.eg.pre <- 0.105 * sqrt(29) # without dropouts

######## post-assessment
sd.eg.post <- 0.1028  * sqrt(29)
#sd.eg.post <- 0.0872  * sqrt(27) # without outliers
# sd.eg.post <- 0.105  * sqrt(29) # without dropouts

####### control group
######## pre-assessment

sd.cg.pre <- 0.0985 * sqrt(36)
#sd.cg.pre <- 0.0860 * sqrt(30)  # without outliers
# sd.cg.pre <- 0.121 * sqrt(22) # without dropouts

######## post-assessment
sd.cg.post <- 0.1094  * sqrt(22)
#sd.cg.post <- 0.0939  * sqrt(22)  # without outliers
# sd.cg.post <- 0.121  * sqrt(22) # without dropouts

###### Cohen's d (post)

(0.926-0.669)/(sqrt(((21*(sd.cg.post^2)) + (28*(sd.eg.post^2)))/49))
#(0.878-0.612)/(sqrt(((21*(sd.cg.post^2)) + (26*(sd.eg.post^2)))/47))  # without outliers
#(0.872-0.700)/(sqrt(((21*(sd.cg.post^2)) + (28*(sd.eg.post^2)))/49)) # without dropouts

###### Cohen's d for interaction effect

lme.dscore(gsi.lmer, dat_long, type="lme4")

####### post-hoc for p-value and t-test interaction effect

emmeans(gsi.lmer, list(pairwise ~ Condition*MZ), adjust = NULL)



#### Depression

dat_long <- gather(dat_wide, MZ, DEPR, DEPR_SCL_pre:DEPR_SCL_post, factor_key=TRUE) # transform to long format

depr.lmer <- lmer(DEPR ~ MZ * Condition + (1 | ID), dat_long, REML = FALSE) # model


##### assumptions

plot_model(depr.lmer, type='diag') #checks all assumptions (visual inspection)
# all assumptions seem to be fulfilled

##### test statistic


summary(depr.lmer) # results
anova(depr.lmer) # results with f-statistic
confint(depr.lmer) # confident intervals


##### cohen's d (post effects)

###### counting N

####### experimental group

table(dat_wide$Dropout[dat_wide$Condition=="Experimental"])

####### control group

table(dat_wide$Dropout[dat_wide$Condition=="Control"])

emmeans(depr.lmer, "Condition", "MZ") # marginal means


###### calculating SD out of SE

####### intervention group
######## pre-assessment
sd.eg.pre <- 0.141 * sqrt(36)
# sd.eg.pre <- 0.129 * sqrt(32) # without outliers
# sd.eg.pre <- 0.151 * sqrt(29) # without dropouts

######## post-assessment
sd.eg.post <-  0.149 * sqrt(29)
# sd.eg.post <-  0.137 * sqrt(27) # without outliers
# sd.eg.post <- 0.151  * sqrt(29) # without dropouts

####### control group
######## pre-assessment

sd.cg.pre <- 0.141 * sqrt(36)
# sd.cg.pre <- 0.133 * sqrt(30) # without outliers
# sd.cg.pre <- 0.174 * sqrt(22) # without dropouts

######## post-assessment
sd.cg.post <- 0.162 * sqrt(22)
# sd.cg.post <- 0.149 * sqrt(22)  # without outliers
# sd.cg.post <- 0.174  * sqrt(22) # without dropouts

###### Cohen's d (post)

(1.434-0.943)/(sqrt(((21*(sd.cg.post^2)) + (28*(sd.eg.post^2)))/49))
# (1.404-0.889)/(sqrt(((21*(sd.cg.post^2)) + (26*(sd.eg.post^2)))/47))# without outliers
# (1.41-1.01)/(sqrt(((21*(sd.cg.post^2)) + (28*(sd.eg.post^2)))/49)) # without dropouts

###### Cohen's d for interaction effect

lme.dscore(depr.lmer, dat_long, type="lme4")

####### post-hoc for p-value and t-test interaction effect

emmeans(depr.lmer, list(pairwise ~ Condition*MZ), adjust = NULL)




#### Anxiety

dat_long <- gather(dat_wide, MZ, ANX, ANX_SCL_pre:ANX_SCL_post, factor_key=TRUE) # transform to long format

anx.lmer <- lmer(ANX ~ MZ * Condition + (1 | ID), dat_long, REML = FALSE) # model


##### assumptions

plot_model(anx.lmer, type='diag') #checks all assumptions (visual inspection)
# not normally distributed --> log transformation
anx.lmer.log <- lmer(log1p(ANX) ~ MZ * Condition + (1 | ID), dat_long, REML = FALSE) # logtransformation
plot_model(anx.lmer.log, type='diag') # checks all assumptions with the new model (visual inspection)

##### test statistic

summary(anx.lmer.log) # results
anova(anx.lmer.log) # results with f-statistic
confint(anx.lmer.log) # confident intervals


##### cohen's d (post effects)

###### counting N

####### experimental group

table(dat_wide$Dropout[dat_wide$Condition=="Experimental"])

####### control group

table(dat_wide$Dropout[dat_wide$Condition=="Control"])

emmeans(anx.lmer.log, "Condition", "MZ") # marginal means


###### calculating SD out of SE

####### intervention group
######## pre-assessment
sd.eg.pre <- 0.0588 * sqrt(36)
# sd.eg.pre <- 0.0588 * sqrt(32) # without outliers
# sd.eg.pre <- 0.0622 * sqrt(29) # without dropouts

######## post-assessment
sd.eg.post <-   0.0619 * sqrt(29)
# sd.eg.post <-   0.0619 * sqrt(27) # without outliers
# sd.eg.post <- 0.0622  * sqrt(29) # without dropouts

####### control group
######## pre-assessment

sd.cg.pre <-  0.0588 * sqrt(36)
# sd.cg.pre <-  0.0588 * sqrt(30) # without outliers
# sd.cg.pre <- 0.0714 * sqrt(22) # without dropouts

######## post-assessment
sd.cg.post <- 0.0666  * sqrt(22)
# sd.cg.post <- 0.0666  * sqrt(22) # without outliers
# sd.cg.post <- 0.0714  * sqrt(22) # without dropouts

###### Cohen's d (post)

(0.534-0.361)/(sqrt(((21*(sd.cg.post^2)) + (28*(sd.eg.post^2)))/49))
# (0.516-0.322)/(sqrt(((21*(sd.cg.post^2)) + (26*(sd.eg.post^2)))/47)) # without outliers
# (0.503-0.351)/(sqrt(((21*(sd.cg.post^2)) + (28*(sd.eg.post^2)))/49)) # without dropouts

###### Cohen's d for interaction effect

lme.dscore(anx.lmer.log, dat_long, type="lme4")

####### post-hoc for p-value and t-test interaction effect

emmeans(anx.lmer.log, list(pairwise ~ Condition*MZ), adjust = NULL)



### PSQI

#### global sleep quality

dat_long <- gather(dat_wide, MZ, GSQ, PSQI_global_pre:PSQI_global_post, factor_key=TRUE) # transform to long format

gsq.lmer <- lmer(GSQ ~ MZ * Condition + (1 | ID), dat_long, REML = FALSE) # model


##### assumptions

plot_model(gsq.lmer, type='diag') #checks all assumptions (visual inspection)
# all assumptions seem to be fulfilled

##### test statistic


summary(gsq.lmer) # results
anova (gsq.lmer) # results with f-statistics

confint(gsq.lmer) # confident intervals


##### cohen's d (post effects)

###### counting N

####### experimental group

table(dat_wide$Dropout[dat_wide$Condition=="Experimental"])


####### control group

table(dat_wide$Dropout[dat_wide$Condition=="Control"])

emmeans(gsq.lmer, "Condition", "MZ") # marginal means


###### calculating SD out of SE

####### intervention group
######## pre-assessment
sd.eg.pre <- 0.551 * sqrt(36)
# sd.eg.pre <- 0.520 * sqrt(33) # without outliers
# sd.eg.pre <- 0.606 * sqrt(29) # without dropouts

######## post-assessment
sd.eg.post <- 0.596  * sqrt(29)
# sd.eg.post <- 0.557  * sqrt(26) # without outliers
# sd.eg.post <- 0.606  * sqrt(29) # without dropouts

####### control group
######## pre-assessment

sd.cg.pre <- 0.556 * sqrt(35)
# sd.cg.pre <- 0.509 * sqrt(34)  # without outliers
# sd.cg.pre <- 0.708 * sqrt(22) # without dropouts


######## post-assessment
sd.cg.post <- 0.665  * sqrt(22)
# sd.cg.post <- 0.581  * sqrt(22)  # without outliers
# sd.cg.post <- 0.696  * sqrt(22) # without dropouts

###### Cohen's d (post)

(8.41-6.47)/(sqrt(((21*(sd.cg.post^2)) + (28*(sd.eg.post^2)))/49))
# (8.30-5.88)/(sqrt(((21*(sd.cg.post^2)) + (25*(sd.eg.post^2)))/49))  # without outliers
# (8.27-6.48)/(sqrt(((21*(sd.cg.post^2)) + (28*(sd.eg.post^2)))/49)) # without dropouts

###### Cohen's d for interaction effect

lme.dscore(gsq.lmer, dat_long, type="lme4")

####### post-hoc for p value post effect

emmeans(gsq.lmer, list(pairwise ~ Condition*MZ), adjust = NULL)


############################################################################################################
######### secondary outcome (outlier analyses and sensitivity analyses) ################
############################################################################################################

## Reproduces results display in Table 3 and Table S2, Table S4 (Supplementary Material)

### BSA-F
#### Exercise

dat_long <- gather(dat_wide, MZ, EX, EXERCISE_pre:EXERCISE_post, factor_key=TRUE) # transform to long format

bsaf.lmer <- lmer(EX ~ MZ * Condition + (1 | ID), dat_long, REML = FALSE) # model


##### assumptions

plot_model(bsaf.lmer, type='diag') #checks all assumptions (visual inspection)
# not normally distributed -->  log transformation

bsaf.lmer.log <- lmer(log1p(EX) ~ MZ * Condition + (1 | ID), dat_long, REML = FALSE) # log-transformed model

##### test statistic


summary(bsaf.lmer.log) # results
anova(bsaf.lmer.log) # results with f-statistic
confint(bsaf.lmer.log) # confident intervals


##### cohen's d (post effects)

###### counting N

####### experimental group

table(dat_wide$Dropout[dat_wide$Condition=="Experimental"])

####### control group

table(dat_wide$Dropout[dat_wide$Condition=="Control"])

emmeans(bsaf.lmer.log, "Condition", "MZ") # marginal means


###### calculating SD out of SE

####### intervention group
######## pre-assessment
sd.eg.pre <- 0.304 * sqrt(36)
# sd.eg.pre <- 0.333 * sqrt(29) # without dropouts

######## intermediate-assessment
sd.eg.w9 <- 0.340 * sqrt(28)
# sd.eg.w9 <- 0.338 * sqrt(28) # without dropouts

######## post-assessment
sd.eg.post <-  0.335  * sqrt(29)
# sd.eg.post <- 0.333  * sqrt(29) # without dropouts

####### control group
######## pre-assessment
sd.cg.pre <- 0.304 * sqrt(36)
# sd.cg.pre <- 0.382 * sqrt(22) # without dropouts

######## intermediate-assessment
sd.cg.w9 <- 0.358 * sqrt(25)
# sd.cg.w9 <- 0.382 * sqrt(22) # without dropouts  

######## post-assessment
sd.cg.post <- 0.378  * sqrt(22)
# sd.cg.post <- 0.382  * sqrt(22) # without dropouts  

###### Cohen's d (intermediate)
(1.74-4.68)/(sqrt(((24*(sd.cg.w9^2)) + (27*(sd.eg.w9^2)))/51))
# (1.70-4.74)/(sqrt(((21*(sd.cg.w9^2)) + (27*(sd.eg.w9^2)))/49)) # without dropouts  

###### Cohen's d (post)

(1.53-4.12)/(sqrt(((21*(sd.cg.post^2)) + (28*(sd.eg.post^2)))/49))
# (1.44-4.19)/(sqrt(((21*(sd.cg.post^2)) + (28*(sd.eg.post^2)))/49)) # without dropouts  


###### Cohen's d for interaction effect

lme.dscore(bsaf.lmer.log, dat_long, type="lme4")

####### post-hoc for p-value and t-test interaction effect

emmeans(bsaf.lmer.log, list(pairwise ~ Condition*MZ), adjust = NULL)

############################################################################################################
######### subgroup analysis: depression in depressive disorders with and without comorbidity with anxiety disorders(sensitivity analyses) ################
############################################################################################################

## Reproduces results display in Table 3 and Table S2 (Supplementary Material)

### SCL-90

#### Depression

## secondary outcome (dat_wide_dc)
### BSA-F
#### Exercise

dat_long_d <- gather(dat_wide_d, MZ, DEPR, DEPR_SCL_pre:DEPR_SCL_post, factor_key=TRUE)
d.lmer <- lmer(DEPR ~ MZ * Condition + (1 | ID), dat_long_d, REML = FALSE) # model

##### assumptions

plot_model(d.lmer , type='diag') #checks all assumptions (visual inspection)
# all assumptions seem to be fulfilled

##### test statistic


summary(d.lmer ) # results
anova(d.lmer ) # results with f-statistic
confint(d.lmer ) # confident intervals


##### cohen's d (post effects)

###### counting N

####### experimental group

table(dat_wide_d$Dropout[dat_wide_d$Condition=="Experimental"])

####### control group

table(dat_wide_d$Dropout[dat_wide_d$Condition=="Control"])

emmeans(d.lmer , "Condition", "MZ") # marginal means


###### calculating SD out of SE

####### intervention group
######## pre-assessment
sd.eg.pre <- 0.164  * sqrt(23) 
# sd.eg.pre <- 0.168  * sqrt(21) # without dropouts

######## post-assessment
sd.eg.post <- 0.168 * sqrt(21)
# sd.eg.post <- 0.168  * sqrt(21) # without dropouts

####### control group
######## pre-assessment
sd.cg.pre <- 0.160 * sqrt(24) 
# sd.cg.pre <- 0.214 * sqrt(13) # without dropouts

######## post-assessment
sd.cg.post <- 0.196  * sqrt(13)
# sd.cg.post <- 0.214  * sqrt(13) # without dropouts

###### Cohen's d (post)
(1.81- 1.10)/(sqrt(((12*(sd.cg.post^2)) + (20*(sd.eg.post^2)))/32))
# (1.86-1.10)/(sqrt(((12*(sd.cg.post^2)) + (20*(sd.eg.post^2)))/32)) # without dropouts

###### Cohen's d for interaction effect

lme.dscore(d.lmer , dat_long_d, type="lme4")

####### post-hoc for p-value and t-test interaction effect

emmeans(d.lmer , list(pairwise ~ Condition*MZ), adjust = NULL)


############################################################################################################
######### explorative analyses: prediction of change of primary outcomes from change of exercise ###########
############################################################################################################

## Reproduces results display in S4 (Supplementary Material)

### SCL-90, PSQI, BSA-F

#### GSI
##### both treatment arms
lm.change.gsi_both <- lm(GSI_SCL_change ~ EXERCISE_change, data = dat_wide, na.action = na.exclude)
summary(lm.change.gsi_both)

###### standardize
lm.change.gsi_both.beta <- lm.beta(lm.change.gsi_both)
print(lm.change.gsi_both.beta)
summary(lm.change.gsi_both.beta)
coef(lm.change.gsi_both.beta)

##### intervention group
lm.change.gsi_ig <- lm(GSI_SCL_change ~ EXERCISE_change, data = dat_wide_ig, na.action = na.exclude)

summary(lm.change.gsi_ig)

###### standardize
lm.change.gsi_ig.beta <- lm.beta(lm.change.gsi_ig)
print(lm.change.gsi_ig.beta)
summary(lm.change.gsi_ig.beta)
coef(lm.change.gsi_ig.beta)

##### control group
lm.change.gsi_cg <- lm(GSI_SCL_change ~ EXERCISE_change, data = dat_wide_cg, na.action = na.exclude)

summary(lm.change.gsi_cg)

###### standardize
lm.change.gsi_cg.beta <- lm.beta(lm.change.gsi_cg)
print(lm.change.gsi_cg.beta)
summary(lm.change.gsi_cg.beta)
coef(lm.change.gsi_cg.beta)


#### Depression
##### both treatment arms
lm.change.depr_both <- lm(DEPR_SCL_change ~ EXERCISE_change, data = dat_wide, na.action = na.exclude)

summary(lm.change.depr_both)

###### standardize
lm.change.depr_both.beta <- lm.beta(lm.change.depr_both)
print(lm.change.depr_both.beta)
summary(lm.change.depr_both.beta)
coef(lm.change.depr_both.beta)


##### intervention group
lm.change.depr_ig <- lm(DEPR_SCL_change ~ EXERCISE_change, data = dat_wide_ig, na.action = na.exclude)

summary(lm.change.depr_ig)

###### standardize
lm.change.depr_ig.beta <- lm.beta(lm.change.depr_ig)
coef(lm.change.depr_ig.beta)


##### control group
lm.change.depr_cg <- lm(DEPR_SCL_change ~ EXERCISE_change, data = dat_wide_cg, na.action = na.exclude)
summary(lm.change.gsi_cg)


###### standardize
lm.change.depr_cg.beta <- lm.beta(lm.change.depr_cg)
print(lm.change.depr_cg.beta)
summary(lm.change.depr_cg.beta)
coef(lm.change.depr_cg.beta)


#### Anxiety
##### both treatment arms
lm.change.anx_both <- lm(ANX_SCL_change ~ EXERCISE_change, data = dat_wide, na.action = na.exclude)

summary(lm.change.anx_both)


###### standardize
lm.change.anx_both.beta <- lm.beta(lm.change.anx_both)
coef(lm.change.anx_both.beta)

##### intervention group
lm.change.anx_ig <- lm(ANX_SCL_change ~ EXERCISE_change, data = dat_wide_ig, na.action = na.exclude)

summary(lm.change.anx_ig)

###### standardize
lm.change.anx_ig.beta <- lm.beta(lm.change.anx_ig)
coef(lm.change.anx_ig.beta)

##### control group
lm.change.anx_cg <- lm(ANX_SCL_change ~ EXERCISE_change, data = dat_wide_cg, na.action = na.exclude)

summary(lm.change.anx_cg)


###### standardize
lm.change.anx_cg.beta <- lm.beta(lm.change.anx_cg)
coef(lm.change.anx_cg.beta)

#### global sleep quality
##### both treatment arms

lm.change.gsq_both <- lm(PSQI_global_change ~ EXERCISE_change, data = dat_wide, na.action = na.exclude)
summary(lm.change.gsq_both)


###### standardize
lm.change.gsq_both.beta <- lm.beta(lm.change.gsq_both)
coef(lm.change.gsq_both.beta)


##### intervention group
lm.change.gsq_ig <- lm(PSQI_global_change ~ EXERCISE_change, data = dat_wide_ig, na.action = na.exclude)
summary(lm.change.gsq_ig)


###### standardize
lm.change.gsq_ig.beta <- lm.beta(lm.change.gsq_ig)
coef(lm.change.gsq_ig.beta)


#####  control group
lm.change.gsq_cg <- lm(PSQI_global_change ~ EXERCISE_change, data = dat_wide_cg, na.action = na.exclude)

summary(lm.change.gsq_cg)


###### standardize
lm.change.gsq_cg.beta <- lm.beta(lm.change.gsq_cg)
coef(lm.change.gsq_cg.beta)


############################################################################################################
########### Outlier analyses ################
############################################################################################################

cut.hat <- 3*((3+1)/72) # cut-off value for leverage
cut.sr <- 3 # cut-off value for studentized residuals
cut.cd <- 1 # cut-off value for cook distance

par(mar=c(1,1,1,1)) # multiple plots
par(mfrow=c(2,2)) # multiple plots

##GSI

plot(hatvalues(gsi.lmer),pch="*", cex=2, ylab="Leverage") # leverage
abline(h=cut.hat, col="red")
text(x=1:length(hatvalues(gsi.lmer))+1, y=hatvalues(gsi.lmer), labels=ifelse(hatvalues(gsi.lmer)>cut.hat, names(hatvalues(gsi.lmer)),""), col="red") 

plot(rstudent(gsi.lmer),pch="*", cex=2, ylab="Cross-validated studentized residuals")
abline(h=cut.sr, col="red")
text(x=1:length(rstudent(gsi.lmer))+1, y=rstudent(gsi.lmer), labels=ifelse(rstudent(gsi.lmer)>cut.sr, names(rstudent(gsi.lmer)),""), col="red")

plot(cooks.distance(gsi.lmer),pch="*", cex=2, ylab="Cooks statistic")
abline(h=cut.cd, col="red")
text(x=1:length(cooks.distance(gsi.lmer))+1, y=cooks.distance(gsi.lmer), labels=ifelse(cooks.distance(gsi.lmer)>cut.cd, names(cooks.distance(gsi.lmer)),""), col="red")


# identifying outliers

out.3 <- summary(hatvalues(gsi.lmer) > cut.hat & rstudent(gsi.lmer) > cut.sr & cooks.distance(gsi.lmer) > cut.cd)
# T = 0

out.2 <- summary(hatvalues(gsi.lmer) > cut.hat & cooks.distance(gsi.lmer) > cut.cd)
# T = 10

out.1 <- summary(cooks.distance(gsi.lmer) > cut.cd)
# T = 10

cooks.distance(gsi.lmer) > cut.cd
# potential outliers: 8, 11, 20, 29, 32, 43, 60, 64, 68, 142 (ID:70)

##Global sleep quality

plot(hatvalues(gsq.lmer),pch="*", cex=2, ylab="Leverage") # leverage
abline(h=cut.hat, col="red")
text(x=1:length(hatvalues(gsq.lmer))+1, y=hatvalues(gsq.lmer), labels=ifelse(hatvalues(gsq.lmer)>cut.hat, names(hatvalues(gsq.lmer)),""), col="red") 

plot(rstudent(gsq.lmer),pch="*", cex=2, ylab="Cross-validated studentized residuals")
abline(h=cut.sr, col="red")
text(x=1:length(rstudent(gsq.lmer))+1, y=rstudent(gsq.lmer), labels=ifelse(rstudent(gsq.lmer)>cut.sr, names(rstudent(gsq.lmer)),""), col="red")

plot(cooks.distance(gsq.lmer),pch="*", cex=2, ylab="Cooks statistic")
abline(h=cut.cd, col="red")
text(x=1:length(cooks.distance(gsq.lmer))+1, y=cooks.distance(gsq.lmer), labels=ifelse(cooks.distance(gsq.lmer)>cut.cd, names(cooks.distance(gsq.lmer)),""), col="red")

# detection of outliers

out.3 <- summary(hatvalues(gsq.lmer) > cut.hat & rstudent(gsq.lmer) > cut.sr & cooks.distance(gsq.lmer) > cut.cd)
# T = 3

out.2 <- summary(hatvalues(gsq.lmer) > cut.hat & cooks.distance(gsq.lmer) > cut.cd)
# T = 4

out.1 <- summary(cooks.distance(gsq.lmer) > cut.cd)
# T = 4
cooks.distance(gsq.lmer) > cut.cd
# potential outliers: 8, 62, 122 (50), 142 (70)

##BSAF

plot(hatvalues(bsaf.lmer.log),pch="*", cex=2, ylab="Leverage") # leverage
abline(h=cut.hat, col="red")
text(x=1:length(hatvalues(bsaf.lmer.log))+1, y=hatvalues(bsaf.lmer.log), labels=ifelse(hatvalues(bsaf.lmer.log)>cut.hat, names(hatvalues(bsaf.lmer.log)),""), col="red") 

plot(rstudent(bsaf.lmer.log),pch="*", cex=2, ylab="Cross-validated studentized residuals")
abline(h=cut.sr, col="red")
text(x=1:length(rstudent(bsaf.lmer.log))+1, y=rstudent(bsaf.lmer.log), labels=ifelse(rstudent(bsaf.lmer.log)>cut.sr, names(rstudent(bsaf.lmer.log)),""), col="red")

plot(cooks.distance(bsaf.lmer.log),pch="*", cex=2, ylab="Cooks statistic")
abline(h=cut.cd, col="red")
text(x=1:length(cooks.distance(bsaf.lmer.log))+1, y=cooks.distance(bsaf.lmer.log), labels=ifelse(cooks.distance(bsaf.lmer.log)>cut.cd, names(cooks.distance(bsaf.lmer.log)),""), col="red")


# detection of outliers

out.3 <- summary(hatvalues(bsaf.lmer.log) > cut.hat & rstudent(bsaf.lmer.log) > cut.sr & cooks.distance(bsaf.lmer.log) > cut.cd)
# T = 0

out.2 <- summary(hatvalues(bsaf.lmer.log) > cut.hat & cooks.distance(bsaf.lmer.log) > cut.cd)
# T = 0

out.1 <- summary(cooks.distance(bsaf.lmer.log) > cut.cd)
# T = 0