# Guide Descriptif des Interfaces - Projet Forest Trace

Ce document détaille le rôle et les fonctionnalités de chaque écran pour votre mémoire de Licence 3.

---

## 📱 APPLICATION MOBILE (PARCOURS UTILISATEUR)

### 1. Authentification ({{DATA:SCREEN:SCREEN_59}})
*   **Rôle :** Point d'entrée sécurisé de l'application.
*   **Fonctionnalités :** Permet la connexion via email ou réseaux sociaux. Il introduit immédiatement la charte graphique et propose un choix de rôle (Éco-Guerrier ou Admin) pour la démonstration.

### 2. Tableau de Bord (Accueil) ({{DATA:SCREEN:SCREEN_81}})
*   **Rôle :** Centre de pilotage de l'utilisateur.
*   **Fonctionnalités :** Affiche l'impact écologique en temps réel (CO2 économisé, nombre d'objets recyclés, arbres plantés). Un bouton central "Lancer le scan" incite à l'action immédiate.

### 3. Scanner IA ({{DATA:SCREEN:SCREEN_33}})
*   **Rôle :** Interface technologique (Cœur du projet).
*   **Fonctionnalités :** Utilise la vision par ordinateur pour détecter l'objet dans le viseur. Une confirmation visuelle (vibration/animation) indique quand l'IA a identifié le matériau.

### 4. Résultat : Recyclable ({{DATA:SCREEN:SCREEN_38}})
*   **Rôle :** Aide à la décision pour les produits valorisables.
*   **Fonctionnalités :** Affiche le type de matériau (ex: PET 01) et donne une instruction physique claire : "BAC JAUNE". Il visualise également la transformation (le déchet devient un nouveau produit).

### 5. Résultat : Non-Recyclable ({{DATA:SCREEN:SCREEN_34}})
*   **Rôle :** Prévention des erreurs de tri.
*   **Fonctionnalités :** Indique quand un objet ne peut pas être traité (ex: carton souillé). Il redirige l'utilisateur vers le "BAC NOIR" et explique pourquoi le recyclage est impossible dans ce cas précis.

### 6. Option : Upcycling ({{DATA:SCREEN:SCREEN_31}})
*   **Rôle :** Promotion de l'économie circulaire par la réutilisation.
*   **Fonctionnalités :** Propose des tutoriels pour transformer un déchet en objet de design (ex: lampe à partir d'un bocal). C'est la partie "Innovation par l'usage" du projet.

### 7. Détails Projet Upcycling ({{DATA:SCREEN:SCREEN_49}})
*   **Rôle :** Guide pratique étape par étape.
*   **Fonctionnalités :** Liste les matériaux nécessaires et détaille les étapes de fabrication (Nettoyer, Percer, Assembler) avec des visuels réalistes.

### 8. Points de Collecte ({{DATA:SCREEN:SCREEN_88}})
*   **Rôle :** Pont entre le numérique et le physique.
*   **Fonctionnalités :** Carte interactive géolocalisée affichant les bacs de tri les plus proches pour permettre à l'utilisateur de finaliser son action de recyclage.

### 9. Communauté ({{DATA:SCREEN:SCREEN_53}})
*   **Rôle :** Levier de sensibilisation et de gamification.
*   **Fonctionnalités :** Classement des meilleurs trieurs, défis collectifs et flux d'activité pour encourager l'engagement social autour de l'écologie.

### 10. Historique & Profil ({{DATA:SCREEN:SCREEN_60}} & {{DATA:SCREEN:SCREEN_70}})
*   **Rôle :** Suivi personnel et récompenses.
*   **Fonctionnalités :** Journal de tous les scans effectués et vitrine des badges obtenus (Expert Plastique, etc.) pour valoriser les efforts de l'utilisateur.

---

## 💻 DASHBOARD WEB (ADMINISTRATION)

### 1. Vue d'Ensemble Admin ({{DATA:SCREEN:SCREEN_13}})
*   **Rôle :** Supervision globale du système.
*   **Fonctionnalités :** KPIs stratégiques, suivi des performances de l'IA et journal des activités récentes de tous les utilisateurs.

### 2. Gestion des Déchets ({{DATA:SCREEN:SCREEN_61}})
*   **Rôle :** Optimisation de la logistique de tri.
*   **Fonctionnalités :** Suivi du taux de remplissage des bacs connectés et planification des collectes pour éviter les débordements.

### 3. Statistiques IA ({{DATA:SCREEN:SCREEN_2}})
*   **Rôle :** Monitoring technique de l'intelligence artificielle.
*   **Fonctionnalités :** Analyse de la précision des algorithmes OCR et de classification d'images pour améliorer continuellement le système.

### 4. Gestion de la Communauté ({{DATA:SCREEN:SCREEN_77}})
*   **Rôle :** Modération et animation.
*   **Fonctionnalités :** Validation des projets d'upcycling soumis par les utilisateurs et gestion des défis communautaires.