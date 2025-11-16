# 📚 Flutter Meals App

**Flutter Meals App** est une application mobile développée avec **Flutter** permettant de parcourir des catégories de repas, afficher des plats, consulter leurs détails et gérer une liste de favoris.  
Ce projet permet d’apprendre la navigation, la gestion d’état, la structuration d’un projet complexe et l’utilisation de widgets avancés.

---

## 🎯 Objectifs du projet

- Comprendre la navigation entre plusieurs écrans
- Gérer la logique des favoris
- Utiliser des modèles de données complexes
- Afficher des listes filtrées (catégories → repas)
- Apprendre à structurer un projet Flutter plus avancé
- Manipuler des widgets tels que `GridView`, `ListView`, `SwitchListTile`, etc.
- Construire des écrans propres et réutilisables

---

## 🧩 Fonctionnalités

- Afficher les catégories de repas
- Afficher les repas d’une catégorie donnée
- Consulter les détails d’un plat (ingrédients, étapes…)
- Ajouter ou retirer un plat des favoris
- Filtrer les repas via un écran de filtres (sans gluten, végétarien…)
- Navigation avancée entre plusieurs écrans
- Interface moderne et intuitive

---

## 🛠️ Technologies utilisées

- **Flutter**
- **Dart**
- Navigation Flutter (Navigator, routes)
- State management simple (`setState`)
- Widgets Material avancés
- Données statiques ou mockées (selon ton projet)

---

### Catégories
![Categories](assets/screenshots/home.png)

### Liste des repas
![Meals](assets/screenshots/screen_1.png)

### Détails d’un repas
![Meal Detail](assets/screenshots/screen_2.png)

### Filtres
![Filters](assets/screenshots/screen_3.png)

### Filtres
![Filters](assets/screenshots/filter.png)

### Filtres
![Filters](assets/screenshots/favories.png)

---

## 🧱 Architecture simple du projet

```text
lib/
 ├─ main.dart                         # Point d'entrée de l'application
 ├─ data/
 │    ├─ dummy_data.dart              # Données des repas et catégories
 │    └─ meal_model.dart              # Modèle Meal
 ├─ screens/
 │    ├─ categories_screen.dart       # Écran des catégories
 │    ├─ meals_screen.dart            # Liste des repas d'une catégorie
 │    ├─ meal_detail_screen.dart      # Détails d’un repas
 │    └─ filters_screen.dart          # Écran des filtres
 ├─ widgets/
 │    ├─ category_item.dart           # Widget d’une catégorie
 │    ├─ meal_item.dart               # Widget d’un repas
 │    └─ meal_traits.dart             # Traits du repas (durée, complexité)
 └─ providers/ (si utilisé)
      └─ favoris, filtres, etc.
