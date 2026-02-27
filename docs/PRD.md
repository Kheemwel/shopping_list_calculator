# 🛒 Shopping List Calculator — Product Requirements Document (PRD)

**Version:** 1.1.0  
**Date:** February 27, 2026  
**Status:** Draft

---

## 1. Overview

### 1.1 Problem Statement

Shoppers frequently overspend their budgets because they have no quick way to track a running total of items in their cart. Pen-and-paper lists are slow and error-prone; general note apps offer no calculation. There is a gap for a **fast, offline-first, budget-aware shopping list** on mobile.

### 1.2 Goal

Deliver a lightweight, beautiful, and fully offline mobile application that lets users:

- Create named shopping lists with a set currency and budget.
- Add items with a name, emoji, and price.
- See the running total and remaining budget in real time.

### 1.3 Vision Statement

> _"Feel confident at the checkout — always know what your cart will cost before you pay."_

---

## 2. Target Audience

| Persona                 | Description                                                                                    |
| ----------------------- | ---------------------------------------------------------------------------------------------- |
| 🏠 **The Home Shopper** | Does weekly grocery runs, has a fixed household budget. Wants a quick list-and-calculate tool. |
| 🎓 **The Student**      | Budget-conscious, shops for essentials. Values a simple, no-signup, offline app.               |
| 🧳 **The Traveler**     | Shops abroad in different currencies. Needs flexible currency/unit support.                    |

---

## 3. Scope

### ✅ In-Scope (v1.1)

- Create, view, and delete shopping lists.
- Add, edit, and delete items within a list.
- Set a budget per list and track remaining balance in real time.
- Choose a currency unit from presets or enter a custom one.
- Assign emoji symbols to lists and items.
- Full offline operation with local data persistence (ObjectBox).
- Swipe-to-delete with confirmation dialogs.
- Glassmorphism UI with a blue primary theme (default).
- **[NEW v1.1]** Light / Dark mode toggle button — defaults to **Light Mode**.
- **[NEW v1.1]** Aesthetic style toggle: **Glassmorphism** ↔ **Neumorphism** — defaults to **Glassmorphism**.
- **[NEW v1.1]** Color scheme selector with 11 options — defaults to **Blue**:  
  Blue · Purple · Green · Red · Orange · Yellow · Blue-Green · Blue-Purple · Blue-Red · Blue-Orange · Blue-Yellow.

### ❌ Out-of-Scope (v1.0)

- Cloud sync or account creation.
- Sharing lists with other users.
- Barcode scanning or product lookup.
- Push notifications or reminders.
- Import/export (planned for v2.0).

---

## 4. User Stories & Acceptance Criteria

### Epic 1 — Shopping List Management

| ID    | User Story                                                                                                                  | Acceptance Criteria                                                                                                       |
| ----- | --------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| US-01 | As a user, I want to create a shopping list with a name, emoji, budget, and currency so I can organize my shopping by trip. | Dialog appears when FAB is tapped. All fields are validated before saving. Saved list appears immediately on home screen. |
| US-02 | As a user, I want to see all my shopping lists on the home screen so I can quickly access them.                             | Lists display emoji, name, and creation date. Order is newest-first.                                                      |
| US-03 | As a user, I want to delete a shopping list by swiping it so I can keep my list clean.                                      | Swipe reveals a delete action. A confirmation dialog appears before permanent deletion.                                   |
| US-04 | As a user, I want new lists to open automatically after creation so I can start adding items right away.                    | After tapping "Save" in the creation dialog, the Shopping List Screen opens with that list loaded.                        |

### Epic 2 — Item Management

| ID    | User Story                                                                                                                    | Acceptance Criteria                                                                            |
| ----- | ----------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------- |
| US-05 | As a user, I want to add items with an emoji, name, and price to my list so I can track what I need.                          | Tapping the FAB opens an Add Item dialog. Saved items appear immediately.                      |
| US-06 | As a user, I want to edit an item by long-pressing it so I can correct mistakes.                                              | Long press opens an Edit Item dialog pre-filled with current values. Changes update instantly. |
| US-07 | As a user, I want to delete an item by swiping it so I can remove items I no longer need.                                     | Swipe reveals delete action. Confirmation dialog shown before deletion.                        |
| US-08 | As a user, I want the total price to update automatically when I add, edit, or delete items so I always see my current spend. | Bottom bar reflects updated totals within the same frame as any change.                        |

### Epic 3 — Budget Tracking

| ID    | User Story                                                                                                                                 | Acceptance Criteria                                                                     |
| ----- | ------------------------------------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------- |
| US-09 | As a user, I want to see my total budget, amount spent, and remaining balance on the Shopping List Screen so I know if I am within budget. | Bottom bar always shows: Budget, Spent, and Remaining. Remaining turns red if negative. |

### Epic 4 — Selection Helpers

| ID    | User Story                                                                                                      | Acceptance Criteria                                                                                                                    |
| ----- | --------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------- |
| US-10 | As a user, I want to pick a currency from a preset list or type a custom one so I can match my local currency.  | Unit Selector shows preset tiles. A "Custom" option exposes a text field. Selected unit is displayed on home list card.                |
| US-11 | As a user, I want to search and pick an emoji using an emoji picker so I can visually identify lists and items. | Emoji Selector shows all emojis in a scrollable grid. A search bar filters results. Tapping an emoji selects it and closes the picker. |

---

## 5. Non-Functional Requirements

| Category          | Requirement                                                                                                      |
| ----------------- | ---------------------------------------------------------------------------------------------------------------- |
| **Performance**   | App cold-start < 1.5 seconds. List/item operations take < 50 ms (ObjectBox is sub-millisecond for local ops).    |
| **Offline**       | 100% offline. No network permission required. All data persists across app restarts.                             |
| **Accessibility** | All interactive targets ≥ 48 × 48 dp. Sufficient color contrast on all text for both Light and Dark mode.        |
| **Platform**      | Android (primary). iOS (secondary). Minimum Android SDK: 21.                                                     |
| **Design**        | Supports Glassmorphism and Neumorphism aesthetics. Blue primary color default. Emoji-first icon language.        |
| **Theming**         | Theme mode preference (Light/Dark) and aesthetic style (Glass/Neuro) and color scheme persisted across restarts via ObjectBox.   |
| **Data Safety**   | No data leaves the device in v1.1.                                                                               |

---

## 6. User Stories — Theme & Appearance (v1.1)

| ID    | User Story                                                                                                        | Acceptance Criteria                                                                                                        |
| ----- | ----------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------- |
| US-12 | As a user, I want to toggle Light / Dark mode so the app is comfortable in any lighting condition.                | A toggle button in the top bar switches modes. Default is Light. Preference is saved and restored on next app launch.      |
| US-13 | As a user, I want to switch between Glassmorphism and Neumorphism aesthetic so the app matches my personal taste. | A toggle button cycles between Glass and Neuro styles. Default is Glassmorphism. Preference persists across restarts.      |
| US-14 | As a user, I want to select a color scheme from 11 options so I can personalize the app's primary palette.        | A color chip row in Settings / top bar shows all 11 colors. Tapping one applies it immediately. Default is Blue. Persists. |

---

## 7. Milestones & Suggested Timeline

| Phase                       | Tasks                                                                                                 | Duration |
| --------------------------- | ----------------------------------------------------------------------------------------------------- | -------- |
| **Phase 1 – Foundation**    | Project setup, theming, ObjectBox integration, app navigation shell                                   | Week 1   |
| **Phase 2 – Core Features** | Home Screen, Shopping List Screen, add/edit/delete flows                                              | Week 2–3 |
| **Phase 3 – Helpers**       | Emoji Selector, Unit Selector                                                                         | Week 3   |
| **Phase 4 – Polish**        | Animations, glassmorphism/neumorphism refinement, swipe gestures, confirmation dialogs                | Week 4   |
| **Phase 5 – Theme Engine**  | Light/Dark toggle, Glass/Neuro toggle, 11-color scheme selector, preference persistence (ObjectBox)          | Week 4–5 |
| **Phase 6 – Release**       | Testing, icons, splash screen, Play Store prep                                                        | Week 5–6 |
