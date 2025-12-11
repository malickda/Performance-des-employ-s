# 📊 Analyse Stratégique des Performances RH

## 📝 Contexte du Projet
Ce projet vise à analyser les données RH (Dataset HRDataset_v14) pour comprendre les dynamiques de performance au sein de l'entreprise.
L'objectif n'est pas seulement de décrire les notes, mais d'identifier les **facteurs de succès**, de détecter les **anomalies (outliers)** et d'évaluer l'**impact financier** des inefficacités.

* **Outils :** R, Tidyverse (dplyr, ggplot2), Patchwork
* **Compétences clés :** Data Cleaning, Analyse Exploratoire (EDA), Détection d'Outliers, Calcul de ROI, Storytelling.

---

## 🔍 Analyse & Visualisation

### 1. Vue d'ensemble (Dashboard)
Nous avons généré une vue synthétique pour analyser la distribution des scores et l'impact de l'engagement.

![Dashboard Performance](dashboard_performance.png)
*<img width="800" height="1200" alt="image" src="https://github.com/user-attachments/assets/5f2e5c94-4bb8-4d9a-a8f1-1bcacc66f44f" />
*

* **Distribution :** La majorité des employés se situent au niveau 3 ("Fully Meets"). Les niveaux 1 et 2 sont rares.
* **Corrélation :** Le graphique vert démontre une corrélation positive forte : l'engagement moyen passe de **2.40** (pour les moins performants) à **4.48** (pour les Top Performers).

---

### 2. Les Facteurs d'Amélioration (Data Driven)
En croisant les données, nous avons isolé les caractéristiques des "Top Performers" (Note 3 et 4) vs les employés en difficulté (Note 1 et 2).

| Facteur Analysé | Performance Faible (1-2) | Top Performance (3-4) | Conclusion |
| :--- | :---: | :---: | :--- |
| **Engagement** | 2.70 / 5 | **4.35 / 5** | **Facteur Clé.** L'engagement est le moteur n°1. |
| **Satisfaction** | 3.03 / 5 | **4.03 / 5** | Corrélation directe avec la performance. |
| **Projets Spéciaux** | 0.6 projet | **1.2 projets** | Les meilleurs éléments sont 2x plus impliqués dans des projets transverses. |
| **Absences** | 9.6 jours | 10.3 jours | **Paradoxe.** L'absentéisme n'est PAS la cause de la sous-performance. |

---

### 3. Focus : Les "Talents Mal Orientés" (Mismatches)
L'analyse a permis d'isoler 4 profils atypiques présentant un **score d'engagement élevé (> 4)** mais une **sous-performance critique (Note 1 ou 2)**. Ces employés ont la volonté, mais pas les résultats.

| Employé | Manager | Engagement | Performance | Analyse |
| :--- | :--- | :---: | :---: | :--- |
| **Miguel Estremera** | Michael Albert | **5.0** | 2 | **Risque "Gaspillage".** Motivation maximale (5/5) mais échec opérationnel. Problème de poste probable. |
| **Randy Dee** | Brannon Miller | 4.3 | **1** | **Performance Critique.** Résultats au plus bas malgré un bon esprit. |
| **Groupe Albert** | **Michael Albert** | ~4.6 | 2 | Deux employés de cette équipe sont en difficulté malgré une forte motivation. Un audit managérial est recommandé. |

---

### 4. Analyse Financière & ROI (Rentabilité)
Nous avons comparé les salaires de ces employés en difficulté avec la moyenne de leur département pour évaluer la perte financière ("Coût de la sous-performance").

| Employé | Écart Salaire vs Moyenne Dept. | Diagnostic Business | Action Recommandée |
| :--- | :---: | :--- | :--- |
| **Michael Corleone** | **+13.5% (Surpayé)** | **🔴 ALERTE ROUGE.** Payé 8k$ de plus que ses collègues pour une performance insuffisante. Perte sèche pour l'entreprise. | Réévaluation salaire ou poste immédiate. |
| **Miguel Estremera** | **+0.6% (Neutre)** | **🟠 Cohérent.** Payé au prix du marché. Le problème est purement technique. | Formation intensive / Mobilité interne. |
| **Clinton Owad** | **-11.5% (Sous-payé)** | **🟢 Junior.** Salaire bas cohérent avec des résultats de débutant. | Mentoring. |
| **Randy Dee** | **-17.0% (Sous-payé)** | **🟢 Risque Faible.** C'est le moins performant, mais il coûte aussi beaucoup moins cher (-11k$). | Plan d'amélioration (PIP). |

---

## 💡 Recommandations Stratégiques

Suite à cette analyse, voici les 3 axes prioritaires pour la DRH :

1.  **Stop à la chasse aux absences :** Les données prouvent que l'absentéisme n'est pas corrélé à la mauvaise performance. Focaliser l'énergie sur l'engagement.
2.  **Audit du "Cas Corleone" :** Il y a une anomalie salariale critique (+13.5% salaire pour une perf de 2/4) qui doit être réglée pour optimiser la masse salariale.
3.  **Investiguer l'équipe de Michael Albert :** Plusieurs profils très motivés échouent sous sa direction. Un problème de formation ou de management est suspecté.
