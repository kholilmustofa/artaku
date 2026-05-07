# Artaku - Personal Finance Management App
## Implementation Plan & Architecture Design

---

## 1. Project Overview

**Application Name:** Artaku  
**Platform:** Android (Flutter 3.38.5)  
**Target Users:** Students and general users seeking intuitive finance tracking  
**Design Philosophy:** Clean, minimalist, calming, and user-friendly

---

## 2. Design System & Visual Identity

### Color Palette
```
Primary Colors:
- Primary: #4A90E2 (Soft Blue)
- Primary Light: #7AB8F5
- Primary Dark: #2E5F8F

Secondary Colors:
- Secondary: #50C878 (Emerald Green)
- Secondary Light: #7FD99A
- Secondary Dark: #3A9B5C

Neutral Colors:
- Background Light: #F8F9FA
- Background Dark: #1A1D23
- Surface Light: #FFFFFF
- Surface Dark: #2C2F36
- Text Primary Light: #212529
- Text Primary Dark: #F8F9FA
- Text Secondary Light: #6C757D
- Text Secondary Dark: #ADB5BD

Semantic Colors:
- Income: #50C878 (Green)
- Expense: #E74C3C (Soft Red)
- Warning: #F39C12 (Amber)
- Error: #E74C3C (Red)
- Success: #27AE60 (Green)
```

### Typography
```
Font Family: Inter (Google Fonts)

Heading 1: 32sp, Bold, Letter Spacing: -0.5
Heading 2: 24sp, SemiBold, Letter Spacing: 0
Heading 3: 20sp, SemiBold, Letter Spacing: 0.15
Body 1: 16sp, Regular, Letter Spacing: 0.5
Body 2: 14sp, Regular, Letter Spacing: 0.25
Caption: 12sp, Regular, Letter Spacing: 0.4
Button: 14sp, Medium, Letter Spacing: 1.25
```

### Spacing System
```
xs: 4px
sm: 8px
md: 16px
lg: 24px
xl: 32px
xxl: 48px
```

### Component Styling
- Border Radius: 12px (cards), 8px (buttons), 24px (FABs)
- Elevation: 2dp (cards), 4dp (elevated buttons), 8dp (dialogs)
- Icon Size: 24px (standard), 20px (small), 32px (large)

---

## 3. Technical Architecture

### Project Structure
```
artaku/
├── lib/
│   ├── main.dart
│   ├── app.dart
│   ├── core/
│   │   ├── constants/
│   │   │   ├── app_colors.dart
│   │   │   ├── app_text_styles.dart
│   │   │   ├── app_spacing.dart
│   │   │   └── app_constants.dart
│   │   ├── theme/
│   │   │   ├── app_theme.dart
│   │   │   ├── light_theme.dart
│   │   │   └── dark_theme.dart
│   │   ├── routes/
│   │   │   └── app_routes.dart
│   │   ├── utils/
│   │   │   ├── validators.dart
│   │   │   ├── formatters.dart
│   │   │   └── date_utils.dart
│   │   └── widgets/
│   │       ├── custom_button.dart
│   │       ├── custom_text_field.dart
│   │       ├── loading_indicator.dart
│   │       └── error_widget.dart
│   ├── data/
│   │   ├── models/
│   │   │   ├── user_model.dart
│   │   │   ├── transaction_model.dart
│   │   │   ├── category_model.dart
│   │   │   └── user_preferences_model.dart
│   │   ├── repositories/
│   │   │   ├── auth_repository.dart
│   │   │   ├── transaction_repository.dart
│   │   │   ├── user_repository.dart
│   │   │   └── preferences_repository.dart
│   │   └── services/
│   │       ├── database_service.dart
│   │       ├── secure_storage_service.dart
│   │       └── local_storage_service.dart
│   ├── domain/
│   │   ├── entities/
│   │   │   ├── user.dart
│   │   │   ├── transaction.dart
│   │   │   └── category.dart
│   │   └── usecases/
│   │       ├── auth/
│   │       │   ├── login_usecase.dart
│   │       │   ├── register_usecase.dart
│   │       │   └── logout_usecase.dart
│   │       └── transaction/
│   │           ├── add_transaction_usecase.dart
│   │           ├── get_transactions_usecase.dart
│   │           └── delete_transaction_usecase.dart
│   └── presentation/
│       ├── providers/
│       │   ├── auth_provider.dart
│       │   ├── transaction_provider.dart
│       │   ├── theme_provider.dart
│       │   └── preferences_provider.dart
│       └── screens/
│           ├── splash/
│           │   └── splash_screen.dart
│           ├── auth/
│           │   ├── login_screen.dart
│           │   ├── register_screen.dart
│           │   └── forgot_password_screen.dart
│           ├── dashboard/
│           │   ├── dashboard_screen.dart
│           │   └── widgets/
│           │       ├── balance_card.dart
│           │       ├── summary_card.dart
│           │       └── quick_action_button.dart
│           ├── transaction/
│           │   ├── add_transaction_screen.dart
│           │   ├── transaction_history_screen.dart
│           │   └── widgets/
│           │       ├── transaction_card.dart
│           │       └── category_selector.dart
│           ├── summary/
│           │   ├── monthly_summary_screen.dart
│           │   └── widgets/
│           │       ├── expense_chart.dart
│           │       └── category_breakdown.dart
│           ├── settings/
│           │   ├── settings_screen.dart
│           │   └── profile_screen.dart
│           └── widgets/
│               └── bottom_nav_bar.dart
├── assets/
│   ├── images/
│   │   └── logo.png
│   ├── icons/
│   └── fonts/
│       └── Inter/
└── test/
    ├── unit/
    ├── widget/
    └── integration/
```

### State Management
**Choice:** Provider (recommended for Flutter 3.38.5)

**Rationale:**
- Official Flutter recommendation
- Simple and intuitive API
- Excellent performance
- Good community support
- Perfect for medium-sized apps

**Alternative Options:**
- Riverpod (more modern, compile-time safety)
- Bloc (for complex state logic)

### Data Persistence

**Local Database:** SQLite (via sqflite package)
- Store user data
- Store transactions
- Store categories
- Store user preferences

**Secure Storage:** flutter_secure_storage
- Store authentication tokens
- Store sensitive user credentials
- Encrypted key-value storage

**Shared Preferences:** shared_preferences
- Store non-sensitive app settings
- Store theme preferences
- Store currency preferences

---

## 4. Data Models

### User Model
```dart
class User {
  final String id;
  final String name;
  final String email;
  final DateTime createdAt;
  final DateTime? updatedAt;
}
```

### Transaction Model
```dart
class Transaction {
  final String id;
  final String userId;
  final TransactionType type; // income or expense
  final double amount;
  final String categoryId;
  final DateTime date;
  final String? notes;
  final DateTime createdAt;
}

enum TransactionType {
  income,
  expense,
}
```

### Category Model
```dart
class Category {
  final String id;
  final String name;
  final String iconName;
  final String colorHex;
  final TransactionType type;
  final bool isDefault; // system categories vs user-created
}
```

### User Preferences Model
```dart
class UserPreferences {
  final String userId;
  final String currency;
  final ThemeMode themeMode;
  final String locale;
}
```

---

## 5. Screen Specifications

### 5.1 Splash Screen
**Purpose:** Brand introduction and initial app loading

**Components:**
- Artaku logo (centered)
- App name with elegant typography
- Soft gradient background
- Loading indicator

**Logic:**
- Check authentication state
- Navigate to Dashboard if logged in
- Navigate to Login if not authenticated
- Duration: 2-3 seconds

---

### 5.2 Login Screen
**Purpose:** User authentication

**Components:**
- App logo (top)
- Email text field with validation
- Password text field with visibility toggle
- "Forgot Password?" link
- Login button (primary, full-width)
- "Don't have an account? Register" link
- Error message display area

**Validation:**
- Email format validation
- Password minimum length (6 characters)
- Show clear error messages

**Navigation:**
- Success → Dashboard
- Register link → Register Screen
- Forgot Password → Forgot Password Screen

---

### 5.3 Register Screen
**Purpose:** New user account creation

**Components:**
- Back button
- Full name text field
- Email text field
- Password text field with strength indicator
- Confirm password text field
- Register button
- "Already have an account? Login" link

**Validation:**
- Name: required, min 2 characters
- Email: valid format, unique
- Password: min 6 characters, strength indicator
- Confirm password: must match

**Navigation:**
- Success → Dashboard
- Login link → Login Screen

---

### 5.4 Dashboard (Home Screen)
**Purpose:** Financial overview at a glance

**Layout:**
```
┌─────────────────────────────┐
│  Header (User greeting)     │
├─────────────────────────────┤
│  Total Balance Card         │
│  ┌─────────────────────┐   │
│  │  ₹ 45,250.00        │   │
│  │  Total Balance      │   │
│  └─────────────────────┘   │
├─────────────────────────────┤
│  Monthly Summary            │
│  ┌──────────┬──────────┐   │
│  │ Income   │ Expense  │   │
│  │ ₹ 50,000 │ ₹ 4,750  │   │
│  └──────────┴──────────┘   │
├─────────────────────────────┤
│  Recent Transactions        │
│  [List of 5 recent items]   │
├─────────────────────────────┤
│  Floating Action Button (+) │
└─────────────────────────────┘
```

**Components:**
- Greeting text with user name
- Total balance card (large, prominent)
- Monthly income card (green accent)
- Monthly expense card (red accent)
- Recent transactions list (scrollable)
- FAB for adding transactions
- Bottom navigation bar

**Data Display:**
- Real-time balance calculation
- Current month income/expense
- Last 5 transactions

---

### 5.5 Add Transaction Screen
**Purpose:** Create new income or expense entry

**Components:**
- Type selector (Income/Expense toggle)
- Amount input (large, numeric keyboard)
- Category selector (grid or dropdown)
- Date picker (default: today)
- Notes text field (optional)
- Save button

**Validation:**
- Amount: required, > 0
- Category: required
- Date: required, not future

**UX Features:**
- Color changes based on type (green for income, red for expense)
- Large touch targets for category selection
- Quick date selection (today, yesterday, custom)

---

### 5.6 Transaction History Screen
**Purpose:** View and manage all transactions

**Components:**
- Filter options (date range, category, type)
- Search bar
- Transaction list (grouped by date)
- Each transaction card shows:
  - Category icon
  - Transaction name/category
  - Date
  - Amount (colored by type)
- Empty state illustration

**Features:**
- Pull-to-refresh
- Infinite scroll/pagination
- Swipe to delete
- Tap to view details

**Grouping:**
- Group by date (Today, Yesterday, This Week, etc.)
- Show daily totals

---

### 5.7 Monthly Summary Screen
**Purpose:** Visualize spending patterns

**Components:**
- Month selector (previous/next navigation)
- Total income/expense cards
- Pie chart (expense by category)
- Category breakdown list with percentages
- Bar chart (daily spending trend - optional)

**Charts:**
- Use fl_chart or charts_flutter
- Interactive tooltips
- Color-coded categories
- Legend with percentages

**Data:**
- Calculate totals for selected month
- Group expenses by category
- Show top spending categories

---

### 5.8 Settings Screen
**Purpose:** App configuration and preferences

**Components:**
- Profile section (name, email, avatar)
- Currency selector
- Theme toggle (Light/Dark/System)
- Language selector (optional)
- About section (version, terms, privacy)
- Logout button (destructive style)

**Sections:**
1. **Account**
   - View profile
   - Edit profile (optional)

2. **Preferences**
   - Currency selection
   - Theme mode
   - Notifications (future)

3. **About**
   - App version
   - Terms of service
   - Privacy policy

4. **Account Actions**
   - Logout
   - Delete account (optional)

---

### 5.9 Profile Screen
**Purpose:** Display and edit user information

**Components:**
- Avatar placeholder
- User name
- Email address
- Member since date
- Edit button (optional for v1)

---

## 6. Navigation Structure

```
Splash Screen
    ├─→ Login Screen
    │       ├─→ Register Screen
    │       │       └─→ Dashboard
    │       ├─→ Forgot Password Screen
    │       └─→ Dashboard
    └─→ Dashboard (if authenticated)
            ├─→ Add Transaction Screen
            ├─→ Transaction History Screen
            ├─→ Monthly Summary Screen
            └─→ Settings Screen
                    ├─→ Profile Screen
                    └─→ Login Screen (after logout)
```

**Bottom Navigation:**
- Home (Dashboard)
- History (Transactions)
- Summary (Monthly)
- Settings

---

## 7. Required Flutter Packages

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # State Management
  provider: ^6.1.1
  
  # Local Database
  sqflite: ^2.3.0
  path_provider: ^2.1.1
  
  # Secure Storage
  flutter_secure_storage: ^9.0.0
  shared_preferences: ^2.2.2
  
  # UI & Icons
  google_fonts: ^6.1.0
  flutter_svg: ^2.0.9
  
  # Charts
  fl_chart: ^0.65.0
  
  # Date & Time
  intl: ^0.18.1
  
  # Utilities
  uuid: ^4.2.1
  crypto: ^3.0.3
  
  # Form Validation
  email_validator: ^2.1.17

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.1
  mockito: ^5.4.4
  build_runner: ^2.4.7
```

---

## 8. Database Schema

### Users Table
```sql
CREATE TABLE users (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  password_hash TEXT NOT NULL,
  created_at INTEGER NOT NULL,
  updated_at INTEGER
);
```

### Transactions Table
```sql
CREATE TABLE transactions (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  type TEXT NOT NULL CHECK(type IN ('income', 'expense')),
  amount REAL NOT NULL,
  category_id TEXT NOT NULL,
  date INTEGER NOT NULL,
  notes TEXT,
  created_at INTEGER NOT NULL,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (category_id) REFERENCES categories(id)
);
```

### Categories Table
```sql
CREATE TABLE categories (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  icon_name TEXT NOT NULL,
  color_hex TEXT NOT NULL,
  type TEXT NOT NULL CHECK(type IN ('income', 'expense')),
  is_default INTEGER NOT NULL DEFAULT 1
);
```

### User Preferences Table
```sql
CREATE TABLE user_preferences (
  user_id TEXT PRIMARY KEY,
  currency TEXT NOT NULL DEFAULT 'USD',
  theme_mode TEXT NOT NULL DEFAULT 'system',
  locale TEXT NOT NULL DEFAULT 'en',
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
```

---

## 9. Default Categories

### Income Categories
1. Salary (💼, #4A90E2)
2. Freelance (💻, #9B59B6)
3. Investment (📈, #27AE60)
4. Gift (🎁, #E74C3C)
5. Other Income (💰, #95A5A6)

### Expense Categories
1. Food & Dining (🍔, #E67E22)
2. Transportation (🚗, #3498DB)
3. Shopping (🛍️, #E74C3C)
4. Entertainment (🎬, #9B59B6)
5. Bills & Utilities (💡, #F39C12)
6. Healthcare (🏥, #1ABC9C)
7. Education (📚, #2ECC71)
8. Other Expense (📦, #95A5A6)

---

## 10. Security Considerations

### Authentication
- Hash passwords using bcrypt or similar
- Store auth tokens securely using flutter_secure_storage
- Implement session timeout
- Clear sensitive data on logout

### Data Privacy
- Each user can only access their own data
- Implement proper user_id filtering in all queries
- Validate user ownership before any data operation

### Input Validation
- Sanitize all user inputs
- Validate on both client and data layer
- Prevent SQL injection (use parameterized queries)

---

## 11. Performance Optimization

### Database
- Index frequently queried columns (user_id, date, category_id)
- Use pagination for transaction lists
- Implement efficient date range queries

### UI
- Use const constructors where possible
- Implement lazy loading for lists
- Optimize image assets
- Use cached network images if needed

### State Management
- Avoid unnecessary rebuilds
- Use Selector/Consumer wisely
- Implement proper dispose methods

---

## 12. Testing Strategy

### Unit Tests
- Test all business logic
- Test validators and formatters
- Test data models and repositories

### Widget Tests
- Test individual widgets
- Test form validation
- Test navigation flows

### Integration Tests
- Test complete user flows
- Test authentication flow
- Test transaction creation flow

---

## 13. Implementation Phases

### Phase 1: Foundation (Week 1)
- [ ] Set up Flutter project with proper structure
- [ ] Implement design system (colors, typography, themes)
- [ ] Set up database service and models
- [ ] Implement secure storage service
- [ ] Create reusable widgets

### Phase 2: Authentication (Week 1-2)
- [ ] Build splash screen
- [ ] Build login screen with validation
- [ ] Build registration screen
- [ ] Implement authentication logic
- [ ] Set up auth state management
- [ ] Implement forgot password (optional)

### Phase 3: Core Features (Week 2-3)
- [ ] Build dashboard screen
- [ ] Implement transaction repository
- [ ] Build add transaction screen
- [ ] Build transaction history screen
- [ ] Implement transaction CRUD operations
- [ ] Set up bottom navigation

### Phase 4: Analytics & Summary (Week 3-4)
- [ ] Build monthly summary screen
- [ ] Implement chart visualizations
- [ ] Calculate category-wise expenses
- [ ] Implement date filtering

### Phase 5: Settings & Polish (Week 4)
- [ ] Build settings screen
- [ ] Implement theme switching
- [ ] Implement currency selection
- [ ] Build profile screen
- [ ] Add animations and transitions
- [ ] Optimize performance

### Phase 6: Testing & Refinement (Week 5)
- [ ] Write unit tests
- [ ] Write widget tests
- [ ] Conduct user testing
- [ ] Fix bugs and refine UX
- [ ] Optimize app size and performance

---

## 14. Success Metrics

### User Experience
- App launch time < 2 seconds
- Smooth 60fps animations
- Intuitive navigation (< 3 taps to any feature)
- Clear visual feedback for all actions

### Technical
- 100% null-safe code
- > 80% code coverage
- No memory leaks
- Efficient database queries (< 100ms)

### Design
- Consistent design system usage
- Accessible color contrast ratios
- Responsive layouts
- Proper error states and empty states

---

## 15. Future Enhancements (Post-MVP)

1. **Cloud Sync**
   - Firebase integration
   - Multi-device sync
   - Cloud backup

2. **Advanced Features**
   - Budget planning
   - Recurring transactions
   - Bill reminders
   - Export to CSV/PDF
   - Multi-currency support

3. **Social Features**
   - Shared expenses
   - Split bills
   - Family accounts

4. **Analytics**
   - Spending insights
   - Savings goals
   - Financial health score
   - Predictive analytics

5. **Integrations**
   - Bank account linking
   - Receipt scanning
   - Payment gateway integration

---

## 16. Conclusion

This implementation plan provides a comprehensive roadmap for building Artaku, a modern personal finance management application. The architecture is designed to be scalable, maintainable, and user-friendly, following Flutter best practices and Material Design guidelines.

The modular structure allows for easy feature additions and modifications, while the clean separation of concerns ensures code quality and testability. With this plan, the development team can proceed with confidence, knowing that all aspects of the application have been thoughtfully designed.

**Next Steps:**
1. Review and approve this plan
2. Set up the development environment
3. Initialize the Flutter project
4. Begin Phase 1 implementation
5. Iterate based on feedback and testing

---

**Document Version:** 1.0  
**Last Updated:** December 21, 2025  
**Status:** Ready for Implementation
