# TodoApp — Application de Gestion des Tâches

> Mini-Projet Flutter | 2ème Année Cycle Ingénieur | ENSA Tanger | 2025/2026

---

## Description

**TodoApp** est une application mobile de gestion des tâches développée avec Flutter et Dart.  
Elle permet à un utilisateur authentifié de créer, modifier, supprimer et suivre ses tâches personnelles avec un système de priorités et des statistiques de progression.



## Fonctionnalités

- **Authentification** — Login / Register avec validation des champs
- **CRUD complet** — Créer, lire, modifier, supprimer des tâches
- **Priorités** — Haute / Moyenne / Basse avec code couleur
- **Filtres** — Par priorité, afficher/masquer les tâches terminées
- **Statistiques** — Progression globale et répartition par priorité
- **Dark Mode** — Thème clair/sombre automatique (selon le système)
- **Interface responsive** — Material Design 3

---

## Architecture MVC

```
lib/
├── main.dart
├── models/
│   ├── task.dart              # Modèle Task (id, titre, description, priorité, état)
│   └── user.dart              # Modèle User (id, nom, email, mot de passe)
├── controllers/
│   ├── auth_controller.dart   # Logique d'authentification et validation
│   ├── task_controller.dart   # Logique métier des tâches
│   └── database_controller.dart # Accès aux données (SQLite / mémoire)
└── views/
    ├── login_view.dart        # Écran de connexion
    ├── register_view.dart     # Écran d'inscription
    ├── home_view.dart         # Liste des tâches + filtres
    ├── task_form_view.dart    # Formulaire ajout / modification
    └── stats_view.dart        # Écran statistiques
```

---

## Technologies utilisées

| Technologie | Usage |
|-------------|-------|
| Flutter / Dart | Framework mobile cross-platform |
| sqflite | Base de données SQLite locale (Android/iOS) |
| intl | Formatage des dates |
| Material Design 3 | Composants UI modernes |

---

## Installation

### Prérequis

- Flutter SDK ≥ 3.0.0
- Android Studio ou VS Code avec l'extension Flutter
- Un émulateur Android ou un appareil physique

### Étapes

```bash
# 1. Cloner le dépôt
git clone https://github.com/[votre-username]/todo_app.git
cd todo_app

# 2. Installer les dépendances
flutter pub get

# 3. Lancer l'application
flutter run
```

### Lancer sur navigateur (Web)

```bash
flutter run -d chrome
```

### Générer un APK Android

```bash
flutter build apk
```

---

## Auteur

| Nada El Oukili | eloukili.nada@etu.uae.ac.ma |

---

*ENSA Tanger — 2025/2026*