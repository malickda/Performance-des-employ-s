#if(!require(tidyverse)) install.packages("tidyverse")
library(tidyverse)
library(patchwork)

# Importation des données
df<-read_csv("HRDataset_v14.csv")
head(df)
View(df)
no_data_miss <-sum(is.na(df))
print(no_data_miss)
print(colSums(is.na(df)))

# Structure des données
glimpse(df) 
print(summary(df))

# Distribution des Scores de Performance
perf <- ggplot(df, aes(x = PerfScoreID)) +
  geom_histogram(binwidth = 1, fill = "skyblue", color = "black") +
  labs(title = "Distribution des Scores de Performance",
       x = "Score (1 à 4)",
       y = "Nombre d'employés") +
  theme_minimal()



hours <- ggplot(df, aes(y = EngagementSurvey)) +
  geom_boxplot(fill = "orange", color = "black") +
  labs(title = "Analyse des outliers - Engagement",
       y = "Score d'Engagement") +
  theme_minimal()



# Relation : Engagement vs Performance
perf_eng <- ggplot(df, aes(x = as.factor(PerfScoreID), y = EngagementSurvey)) +
  geom_boxplot(fill = "lightgreen") +
  labs(title = "L'engagement influence-t-il la performance ?",
       x = "Score de Performance (1=Mauvais, 4=Excellent)",
       y = "Score d'Engagement") +
  theme_minimal()


 
planche_finale <- (perf + hours) / perf_eng
print(planche_finale)

# Analyse des facteurs d'amélioration
analyse_facteurs <- df %>%
    group_by(PerfScoreID) %>%
    summarise(
        avg_engagement = mean(EngagementSurvey, na.rm = TRUE),
        avg_satisfaction = mean(EmpSatisfaction, na.rm = TRUE),
        avg_absences = mean(Absences, na.rm = TRUE),
        avg_projets = mean(SpecialProjectsCount, na.rm = TRUE),
        avg_salaires = mean(Salary, na.rm = TRUE),
    )
print(analyse_facteurs)

# Trouver les employés "Engagés mais Mal notés" (Gaspillage de potentiel ?)
gaspillage_potentiel <- df %>%
  filter(PerfScoreID <= 2 & EngagementSurvey >= 4) %>%
  select(Employee_Name, Position, DeptID, ManagerName, EngagementSurvey, PerfScoreID)

print(gaspillage_potentiel)

# Comparaison des salaires pour les employés "Engagés mais Mal notés"
moyennes_dept <- df %>%
  group_by(DeptID) %>%
  summarise(Salaire_Moyen_Dept = mean(Salary, na.rm = TRUE))


analyse_cout <- df %>%
  filter(PerfScoreID <= 2 & EngagementSurvey >= 4) %>%
  select(Employee_Name, DeptID, Salary) %>%
  left_join(moyennes_dept, by = "DeptID") %>%
  mutate(
    Ecart_Argent = Salary - Salaire_Moyen_Dept,
    Ecart_Pourcent = round((Ecart_Argent / Salaire_Moyen_Dept) * 100, 1)
  ) %>%
  arrange(desc(Ecart_Argent)) 

print(analyse_cout)