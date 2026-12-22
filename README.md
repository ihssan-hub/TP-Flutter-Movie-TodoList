# 🎬 Disney Movies Watchlist - Flutter

Application Flutter de gestion de films Disney avec authentification, To-Do List et navigation.

**Projet réalisé dans le cadre des TP Flutter - ENSA Fès**  
**Année : 2025/2026**

---

## 📱 Fonctionnalités

- ✅ **Authentification** : Page de connexion avec validation des champs (Prénom, Nom, Email, Mot de passe)
- ✅ **Menu latéral (Drawer)** : Navigation intégrée avec accès rapide (Accueil, To-Do List, Profil, Déconnexion)
- ✅ **Liste de films Disney** : Affichage avec posters TMDB et images locales
- ✅ **To-Do List (Tâches)** : Gestionnaire de tâches avec filtres, confirmation et annulation de suppression (Undo)
- ✅ **Filtrage** : Tous / À faire / Terminées avec ChoiceChip
- ✅ **Ajout de films & tâches** : Dialogs interactifs avec validation
- ✅ **Navigation par Routes Nommées** : Classe centralisée `AppRoutes` (`/login`, `/home`, `/movies`, `/todo`, `/profile`, `/movie-detail`)
- ✅ **Détail film** : Page dédiée avec synopsis, note TMDB, année et studio
- ✅ **Mode sombre** : Design moderne style TMDB / Disney+

---

## 📸 Captures d'écran

### 🔐 Authentification & Profil
| Connexion | Formulaire Rempli | Profil Utilisateur |
|:---:|:---:|:---:|
| <img src="./lib/Screenshots/login.png" width="260" alt="Page de connexion"> | <img src="./lib/Screenshots/loginTest.png" width="260" alt="Validation connexion"> | <img src="./lib/Screenshots/profil.png" width="260" alt="Profil utilisateur"> |

### 🏠 Navigation & Interface
| Page d'Accueil | Menu Latéral (Drawer) |
|:---:|:---:|
| <img src="./lib/Screenshots/Acceuil.png" width="260" alt="Page d'accueil"> | <img src="./lib/Screenshots/Menu.png" width="260" alt="Menu latéral"> |

### 🎬 Détails Films & 📝 Gestion des Tâches
| Détail d'un Film | Ajout d'une Tâche | Test Liste des Tâches |
|:---:|:---:|:---:|
| <img src="./lib/Screenshots/DetailsFilm.png" width="260" alt="Détail d'un film"> | <img src="./lib/Screenshots/ajoutTache.png" width="260" alt="Ajout d'une tâche"> | <img src="./lib/Screenshots/testeTache.PNG" width="260" alt="Test liste des tâches"> |

---

## 🛠️ Technologies utilisées

- **Flutter 3.x** (Dart)
- **Material Design 3**
- **StatefulWidget** pour la gestion d'état
- **AppRoutes** avec routes nommées centralisées
- **TMDB API & Local Assets** pour les posters de films

---

## 🚀 Installation & Exécution

```bash
# 1. Cloner le projet
git clone https://github.com/ihssan-hub/TP-Flutter-Movie-TodoList.git

# 2. Accéder au dossier du projet
cd TP-Flutter-Movie-TodoList

# 3. Installer les dépendances
flutter pub get

# 4. Lancer l'application
flutter run
```

### Plateformes supportées
- ✅ Android
- ✅ Windows
- ✅ Web

---

## 📁 Structure du projet

```
lib/
├── main.dart                  # Point d'entrée + configuration des routes AppRoutes
├── models/
│   ├── movies.dart            # Modèle Movie (titre, année, rating, imageUrl...)
│   ├── task.dart              # Modèle TaskItem pour la To-Do List
│   └── user.dart              # Modèle User (authentification & profil)
├── routage/
│   ├── appRoute.dart          # Configuration centralisée AppRoutes
│   └── HomePage.dart          # Page d'accueil avec Drawer & catalogue
├── views/
│   ├── login.dart             # Page de connexion avec validation
│   ├── moviePage.dart         # Liste des films & watchlist
│   ├── MovieDetailPage.dart   # Détail complet d'un film
│   ├── profilePage.dart       # Page profil utilisateur
│   └── todoPage.dart          # Gestionnaire de To-Do List avec filtres & undo
└── Screenshots/               # Captures d'écran de démonstration
```

---

## 🎯 Concepts Flutter appliqués

| Concept | Utilisation |
|---------|-------------|
| `StatefulWidget` | Gestion dynamique de l'état (login, films, tâches) |
| `setState()` | Mise à jour réactive de l'UI |
| `AppRoutes.pushNamed()` | Navigation propre par routes nommées |
| `ListView.builder` / `SliverList` | Listes performantes et scrollables |
| `Image.network` & `Image.asset` | Gestion hybride des images réseau et locales avec fallback |
| `showDialog()` | Boîtes de dialogue interactives pour l'ajout |
| `Dismissible` | Suppression par glissement avec action d'annulation (Undo) |
| `ChoiceChip` | Filtrage dynamique par statut |
| `TextEditingController` | Contrôle et validation des champs texte |
| `GlobalKey<FormState>` | Validation globale du formulaire de login |

---

## 👤 Auteur

**Étudiante en Génie Logiciel & Intelligence Artificielle**  
ENSA Fès - Université Sidi Mohamed Ben Abdellah

---

## 📄 Licence

Projet éducatif - ENSA Fès 2025/2026
