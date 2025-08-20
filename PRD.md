## Product Requirements Document (PRD): KitchenWise – Personalized Healthy Eating

### 1) Product Summary
- **Vision**: Help people eat healthier by delivering personalized, goal-driven meal recommendations and simple plans that fit their life, preferences, and constraints.
- **Target Platforms**: iOS (SwiftUI) initial. Future: iPadOS, watchOS, Web.
- **Primary Users**: Health-conscious individuals and athletes seeking structured, personalized meal guidance without complex tracking.

### 2) Goals & Non-Goals
- **Goals**:
  - **Personalized daily calorie and macros** based on age, sex, height, weight, activity, and goal.
  - **Meal recommendations and daily/weekly plans** mapped to nutrition targets.
  - **Simple onboarding** to collect key inputs in under 2 minutes.
  - **Actionable grocery list** auto-generated from selected meals.
  - **Education-light UX**: concise guidance without overwhelming users.
- **Non-Goals (v1)**:
  - Full medical advice or clinical nutrition guidance.
  - Real-time dietitian chat.
  - Complex biomarker integration.
  - Multi-user household planning.

### 3) Personas (examples)
- **Teen Athlete (example provided)**: Age 15, 65 kg, plays soccer 5x/week, goal: gain weight while staying fit.
- **Busy Professional**: 30s, limited time, wants simple, healthy weight loss.
- **Vegetarian Student**: Budget-aware, wants protein-adequate meals.

### 4) Key Use Cases
- **UC1**: Complete onboarding; get daily calorie target, macro split, and 3–5 meal recommendations/day.
- **UC2**: Swap a recommended meal to respect preferences/allergies.
- **UC3**: Generate and export a grocery list for a week of selected meals.
- **UC4**: Track adherence via simple check-offs; auto-adjust future recs.
- **UC5**: For minors, show safety/education notes and conservative ranges.

### 5) Personalization Engine (v1 approach)
- **Inputs**:
  - **Demographics**: age, sex, height, weight, locale.
  - **Activity**: frequency, intensity, sport type (e.g., soccer 5x/week ~ moderate-to-high).
  - **Goal**: gain, lose, maintain; desired rate (e.g., gain 0.25–0.5 kg/week).
  - **Dietary Profile**: allergies, intolerances, dietary patterns (veg/vegan), dislikes.
  - **Lifestyle**: budget range, cooking skill, time per meal, equipment.
- **Outputs**:
  - Daily energy target (kcal), macro targets (protein, carbs, fat), hydration guidance.
  - Daily/weekly meal plan with recipes; snack suggestions.
  - Grocery list aggregated by aisle/category.
- **Method (non-clinical, conservative)**:
  - Basal energy: age-aware equation (e.g., WHO/Schofield for teens; Mifflin–St Jeor for adults).
  - Activity factor: sport frequency/intensity (soccer practice ×5 → higher TDEE).
  - Goal adjustment: gain +10–15% over TDEE for minors/athletes; avoid aggressive surplus.
  - Macros: 
    - Protein: 1.6–2.0 g/kg/day for athletic gain.
    - Carbs: prioritized for sport performance; 45–55% kcal typical; adjust to time-on-task.
    - Fats: remainder; floor ~20–25% kcal.
  - Guardrails: conservative caps for minors; hydration prompts; avoid fad guidance.
- **Algorithmic Style (v1)**: Rule-based engine with constraints; future: ML re-ranking.

### 6) Example Scenario (from user)
- **Profile**: Age 15, 65 kg, soccer 5×/week, goal: gain weight and stay fit.
- **Engine (illustrative)**:
  - Choose teen-safe TDEE estimate; add +10–15% surplus.
  - Protein target ≈ 1.8 g/kg → ~117 g/day.
  - Carbs focus for training days; balanced fats.
- **Output**:
  - Provide 3 main meals + 1–2 snacks meeting targets.
  - Emphasize whole foods, simple preparation, teen-friendly portions.
  - Show safety note: not medical advice; consult guardian/clinician as needed.

### 7) Feature Set (v1)
- **Onboarding**: progressive form for demographics, activity, goal, preferences.
- **Dashboard**: daily target ring (kcal/macros), today’s meals, quick swaps.
- **Meal Recommendations**: 3–5 per day, with swap and save-to-plan.
- **Recipes**: ingredients, steps, prep time, nutrition per serving.
- **Meal Plan**: 7-day view; add/remove/swap; auto-recalc nutrition.
- **Grocery List**: aggregated from plan; tick-off and share/export.
- **Adherence Tracking**: simple checkmarks; optional notes.
- **Local-first Storage**: user data on-device by default.

### 8) Future Enhancements
- Smart personalization via embeddings/ML re-ranking.
- Apple Health integration for activity import.
- Budget optimizer; dynamic price-aware grocery.
- Push reminders (meal prep, hydration).
- Wearable-friendly quick actions.

### 9) UX Flow (high level)
- **First Run** → Welcome → Onboarding (3–5 screens) → Permission for notifications (optional) → Personalized dashboard → Today’s meals → Grocery list.

### 10) Data Model (draft)
- **UserProfile**: id, age, sex, height_cm, weight_kg, locale, created_at.
- **ActivityProfile**: sport_type, sessions_per_week, duration_min, intensity.
- **Goal**: type {gain|maintain|lose}, rate, notes.
- **DietaryPrefs**: allergens[], dislikes[], diet_type, budget_tier, cooking_skill, time_per_meal_min, equipment[].
- **Recipe**: id, title, ingredients[], steps[], nutrition{cal, protein_g, carbs_g, fat_g}, tags[]
- **MealPlanDay**: date, meals[RecipeRef+servings], totals{cal, p, c, f}
- **GroceryItem**: ingredient, quantity, unit, category, checked

### 11) Content & Data
- **Recipe Source**: Internal seed set; nutrition computed via database (e.g., USDA references) or author-provided.
- **Localization**: Start EN-US; unit toggles (metric/imperial).

### 12) Privacy, Safety, and Compliance
- **Minors**: Provide guardian-friendly notes, conservative guidance; avoid body shaming; educational tone.
- **Disclaimers**: Not medical advice; consult professionals for medical conditions.
- **Data**: Local-first; optional cloud sync later with encryption; clear deletion controls.

### 13) Accessibility
- **Support**: Dynamic Type, VoiceOver, high-contrast, sufficient tap targets, clear copy.

### 14) Success Metrics (KPIs)
- **Activation**: Onboarding completion rate > 80%.
- **Engagement**: 7-day retention > 30%; weekly active users planning ≥ 3 days.
- **Output Quality**: ≥ 70% of users keep ≥ 60% of suggested meals without swaps.
- **Outcome Proxy**: Self-reported progress confidence ≥ 4/5 after 2 weeks.

### 15) Risks & Mitigations
- **Risk**: Inaccurate or unsafe guidance for minors.
  - **Mitigation**: Conservative ranges, safety notes, content review.
- **Risk**: Low recipe variety.
  - **Mitigation**: Tag diversity, swap suggestions, weekly refresh.
- **Risk**: Overly complex onboarding.
  - **Mitigation**: Progressive disclosure; defaults; editable later.

### 16) Release Plan
- **MVP (4–6 weeks)**:
  - Onboarding inputs; rule-based personalization; 3 meals/day recs.
  - Basic recipes; nutrition calc; daily plan; grocery list.
  - Local storage; minimal analytics; disclaimers.
- **v1.1**: Swaps, weekly planner, favorites, improved recipes set.
- **v1.2**: Adherence tracking, push reminders, share/export enhancements.

### 17) Acceptance Criteria (MVP)
- **AC1**: After onboarding, the app computes daily kcal and macro targets consistent with age/activity/goal guardrails.
- **AC2**: For the example profile (15 y/o, 65 kg, soccer 5×/week, gain weight), the app outputs a day plan with at least 3 meals and 1 snack that meets targets within ±10% kcal and protein ≥ 1.6 g/kg.
- **AC3**: Users can swap any recommended meal with at least 3 viable alternatives respecting preferences/allergies.
- **AC4**: A grocery list for a selected 7-day plan aggregates ingredients and supports check-off.
- **AC5**: All user inputs are editable post-onboarding; changes update recommendations.
- **AC6**: App functions fully offline after initial install; no crashes across basic flows.

### 18) Open Questions
- Should we add parental guidance consent flow for users < 16 in certain regions?
- Which nutrition database to standardize on initially (licensing, coverage)?
- How to model training vs rest day macros for athletes in v1?
- Monetization: freemium with premium meal library vs one-time purchase?

### 19) Monetization (proposed)
- **Freemium**: Core personalization and basic recipes free.
- **Premium**: Advanced plans (sport-specific), larger recipe set, weekly planner, sync/export, reminders. Monthly/annual subscription.

### 20) Technical Notes (iOS)
- **Architecture**: SwiftUI + MVVM; local persistence (e.g., Core Data or SQLite), modular nutrition engine.
- **Extensibility**: Recipe content packaged to allow updates; feature flags for experiments. 