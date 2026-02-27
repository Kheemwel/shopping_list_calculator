# 🏗️ Technical Architecture & Data Model

**App:** Shopping List Calculator  
**Version:** 1.1.0  
**Tech Stack:** Flutter · Riverpod (riverpod_generator) · ObjectBox · Material 3  

---

## 1. Architecture Overview

The app follows a **Feature-First + Layered Architecture** pattern with three layers per feature:

```
Presentation → Domain → Data
```

```mermaid
graph TD
    subgraph Presentation Layer
        A[Screens / Pages] --> B[Widgets]
        A --> C[Notifiers / Controllers]
    end

    subgraph Domain Layer
        D[Entities] --> E[Repository Interfaces]
        C --> E
    end

    subgraph Data Layer
        F[Repository Implementations] --> G[ObjectBox Data Source]
        E --> F
        G --> H[(ObjectBox Local DB)]
    end
```

---

## 2. Project Directory Structure

```
lib/
├── core/
│   ├── theme/
│   │   ├── app_theme.dart        # ThemeData, ColorScheme, glassmorphism + neumorphism tokens
│   │   └── app_spacing.dart      # Spacing constants
│   ├── enums/
│   │   └── aesthetic_style.dart  # enum AestheticStyle { glassmorphism, neumorphism }
│   └── utils/
│       ├── currency_presets.dart  # List of preset currency units
│       └── emoji_data.dart        # Full emoji list for the picker
│
├── features/
│   ├── shopping_list/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── shopping_list_model.dart   # ObjectBox @Entity
│   │   │   ├── repositories_impl/
│   │   │   │   └── shopping_list_repo_impl.dart
│   │   │   └── data_sources/
│   │   │       └── objectbox_data_source.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── shopping_list.dart         # Pure Dart entity
│   │   │   └── repositories/
│   │   │       └── shopping_list_repository.dart  # Abstract interface
│   │   └── presentation/
│   │       ├── pages/
│   │       │   └── home_screen.dart
│   │       ├── widgets/
│   │       │   ├── shopping_list_card.dart
│   │       │   └── add_list_dialog.dart
│   │       └── state/
│   │           └── shopping_list_notifier.dart
│   │
│   ├── items/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── item_model.dart            # ObjectBox @Entity
│   │   │   ├── repositories_impl/
│   │   │   │   └── item_repo_impl.dart
│   │   │   └── data_sources/
│   │   │       └── objectbox_data_source.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── shopping_item.dart
│   │   │   └── repositories/
│   │   │       └── item_repository.dart
│   │   └── presentation/
│   │       ├── pages/
│   │       │   └── shopping_list_screen.dart
│   │       ├── widgets/
│   │       │   ├── item_card.dart
│   │       │   ├── add_item_dialog.dart
│   │       │   ├── edit_item_dialog.dart
│   │       │   └── budget_summary_bar.dart
│   │       └── state/
│   │           └── items_notifier.dart
│   │
│   └── preferences/                        # NEW v1.1 — Theme & Aesthetic preferences
│       ├── data/
│       │   ├── models/
│       │   │   └── app_preferences_model.dart       # ObjectBox @Entity (singleton, id = 1)
│       │   └── repositories_impl/
│       │       └── app_preferences_repo_impl.dart   # ObjectBox read/write for preferences
│       └── presentation/
│           ├── state/
│           │   └── app_preferences_notifier.dart    # Riverpod Notifier for theme, aesthetic, color
│           └── widgets/
│               └── appearance_settings_sheet.dart   # Bottom sheet UI (Section 2.5 of UI_SPEC)
│
└── shared/
    ├── widgets/
    │   ├── emoji_selector.dart     # Full-screen emoji picker
    │   ├── unit_selector.dart      # Currency picker bottom sheet
    │   └── confirm_delete_dialog.dart
    └── providers/
        └── objectbox_provider.dart  # Global ObjectBox Store provider
```

---

## 3. Data Models

### 3.1 Entity Relationship Diagram

```mermaid
erDiagram
    ShoppingList {
        int id PK
        string name
        string emoji
        double budget
        string currencyUnit
        DateTime createdAt
    }

    ShoppingItem {
        int id PK
        int shoppingListId FK
        string name
        string emoji
        double price
        DateTime createdAt
    }

    ShoppingList ||--o{ ShoppingItem : "contains"
```

### 3.2 `ShoppingList` Entity

```dart
// lib/features/shopping_list/data/models/shopping_list_model.dart
@Entity()
class ShoppingListModel {
  @Id()
  int id;

  String name;
  String emoji;
  double budget;
  String currencyUnit; // e.g., "₱", "$", "€"
  
  @Property(type: PropertyType.date)
  DateTime createdAt;

  // ObjectBox relation — ToMany is used for items
  @Backlink('shoppingList')
  final items = ToMany<ShoppingItemModel>();

  ShoppingListModel({
    this.id = 0,
    required this.name,
    required this.emoji,
    required this.budget,
    required this.currencyUnit,
    required this.createdAt,
  });
}
```

### 3.3 `ShoppingItem` Entity

```dart
// lib/features/items/data/models/item_model.dart
@Entity()
class ShoppingItemModel {
  @Id()
  int id;

  String name;
  String emoji;
  double price;

  @Property(type: PropertyType.date)
  DateTime createdAt;

  // Relation back to the parent list
  final shoppingList = ToOne<ShoppingListModel>();

  ShoppingItemModel({
    this.id = 0,
    required this.name,
    required this.emoji,
    required this.price,
    required this.createdAt,
  });
}
```

---

## 4. State Management

All state is managed using **Riverpod** with `riverpod_generator`. The key providers are:

| Provider | Type | Responsibility |
|---|---|---|
| `objectboxStoreProvider` | `Provider<Store>` | Single ObjectBox store, initialized at app start |
| `shoppingListsProvider` | `StreamNotifier<List<ShoppingList>>` | Watches all shopping lists, updated on any CRUD |
| `shoppingListItemsProvider(int listId)` | `StreamNotifier<List<ShoppingItem>>` | Watches items for a specific list |
| `listTotalProvider(int listId)` | `Provider<double>` | Derived: sum of all item prices in a list |
| `listRemainingBudgetProvider(int listId)` | `Provider<double>` | Derived: budget − total |
| `appPreferencesProvider` | `Notifier<AppPreferences>` | **NEW v1.1** — Holds ThemeMode, AestheticStyle, and active color scheme ID. Reads/writes via ObjectBox (`AppPreferencesModel`, singleton id = 1). |

### Data Flow — Add Item

```mermaid
sequenceDiagram
    participant User
    participant AddItemDialog
    participant ItemsNotifier
    participant ItemRepository
    participant ObjectBox

    User->>AddItemDialog: Fills emoji, name, price & taps Save
    AddItemDialog->>ItemsNotifier: addItem(listId, emoji, name, price)
    ItemsNotifier->>ItemRepository: save(ShoppingItem)
    ItemRepository->>ObjectBox: box.put(ShoppingItemModel)
    ObjectBox-->>ItemsNotifier: Stream emits updated list
    ItemsNotifier-->>ShoppingListScreen: State updated (rebuild)
    ShoppingListScreen-->>User: Item appears + bottom bar totals updated
```

---

## 5. Dependencies (`pubspec.yaml`)

```yaml
dependencies:
  flutter:
    sdk: flutter

  # State Management
  flutter_riverpod: ^2.5.1
  riverpod_annotation: ^2.3.5

  # Local Persistence (all data + preferences)
  objectbox: ^4.0.0
  objectbox_flutter_libs: ^4.0.0

  # Code Generation (Freezed for immutable entities)
  freezed_annotation: ^2.4.1

  # Routing
  go_router: ^14.2.7

dev_dependencies:
  flutter_test:
    sdk: flutter

  riverpod_generator: ^2.4.3
  build_runner: ^2.4.9
  freezed: ^2.5.2
  objectbox_generator: ^4.0.0
```

> [!NOTE]
> Run `dart run build_runner build --delete-conflicting-outputs` to generate ObjectBox bindings, Riverpod providers, and Freezed models.

---

## 6. Navigation (go_router)

```
/ (HomeScreen)
└── /list/:id  (ShoppingListScreen)
```

Navigation is handled by `go_router`. Passing a `listId` via path parameter to the `ShoppingListScreen` allows the screen to independently load its data via a scoped provider.

---

## 7. ObjectBox Store Initialization

The ObjectBox `Store` is opened once at app startup and provided globally via Riverpod:

```dart
// lib/shared/providers/objectbox_provider.dart
@Riverpod(keepAlive: true)
Store objectboxStore(ObjectboxStoreRef ref) {
  // openStore() is generated by objectbox_generator
  final store = openStore();
  ref.onDispose(store.close);
  return store;
}
```
