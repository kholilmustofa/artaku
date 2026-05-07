# Artaku - Screen Flow & User Journey

## Navigation Architecture

This document outlines the complete user journey through the Artaku application, including all screens, transitions, and user interactions.

---

## 1. Application Entry Points

### Cold Start (First Time User)
```
App Launch
    ↓
Splash Screen (2-3s)
    ↓
Check Authentication State
    ↓
Login Screen (Not Authenticated)
```

### Cold Start (Returning User)
```
App Launch
    ↓
Splash Screen (2-3s)
    ↓
Check Authentication State
    ↓
Dashboard (Authenticated)
```

### Warm Start
```
App Resume
    ↓
Last Active Screen (Authenticated)
```

---

## 2. Authentication Flow

### 2.1 Login Journey

```
Login Screen
    │
    ├─→ [Enter Email & Password]
    │       ↓
    │   [Tap Login Button]
    │       ↓
    │   Validate Credentials
    │       ├─→ Success → Dashboard
    │       └─→ Error → Show Error Message
    │
    ├─→ [Tap "Forgot Password?"]
    │       ↓
    │   Forgot Password Screen
    │       ↓
    │   [Enter Email]
    │       ↓
    │   Send Reset Link
    │       ↓
    │   Confirmation Message
    │       ↓
    │   Back to Login
    │
    └─→ [Tap "Register"]
            ↓
        Register Screen
```

### 2.2 Registration Journey

```
Register Screen
    │
    ├─→ [Enter Name, Email, Password, Confirm Password]
    │       ↓
    │   [Tap Register Button]
    │       ↓
    │   Validate Input
    │       ├─→ Success → Create Account → Dashboard
    │       └─→ Error → Show Error Message
    │
    └─→ [Tap "Login"]
            ↓
        Login Screen
```

---

## 3. Main Application Flow

### 3.1 Dashboard (Home Screen)

```
Dashboard
    │
    ├─→ View Balance Card
    │   └─→ Display: Total Balance
    │
    ├─→ View Monthly Summary Cards
    │   ├─→ Income Card (Green)
    │   └─→ Expense Card (Red)
    │
    ├─→ View Recent Transactions (Last 5)
    │   └─→ [Tap Transaction]
    │           ↓
    │       Transaction Details (Future)
    │
    ├─→ [Tap FAB (+)]
    │       ↓
    │   Add Transaction Screen
    │
    └─→ Bottom Navigation
        ├─→ Home (Current)
        ├─→ History
        ├─→ Summary
        └─→ Settings
```

### 3.2 Add Transaction Flow

```
Add Transaction Screen
    │
    ├─→ [Select Type: Income/Expense]
    │   └─→ UI Updates (Color changes)
    │
    ├─→ [Enter Amount]
    │   └─→ Numeric Keyboard
    │
    ├─→ [Select Category]
    │   └─→ Category Grid
    │       ├─→ Income Categories (if Income selected)
    │       └─→ Expense Categories (if Expense selected)
    │
    ├─→ [Select Date]
    │   └─→ Date Picker
    │       ├─→ Today (Quick Select)
    │       ├─→ Yesterday (Quick Select)
    │       └─→ Custom Date
    │
    ├─→ [Enter Notes (Optional)]
    │   └─→ Text Input
    │
    ├─→ [Tap Save Button]
    │   ├─→ Validate Input
    │   │   ├─→ Success
    │   │   │   ├─→ Save to Database
    │   │   │   ├─→ Show Success Message
    │   │   │   └─→ Navigate to Dashboard
    │   │   └─→ Error
    │   │       └─→ Show Error Message
    │   │
    │   └─→ [Tap Back/Cancel]
    │       └─→ Confirm Discard (if data entered)
    │           ├─→ Yes → Dashboard
    │           └─→ No → Stay on Screen
```

### 3.3 Transaction History Flow

```
Transaction History Screen
    │
    ├─→ View All Transactions (Grouped by Date)
    │   ├─→ Today
    │   ├─→ Yesterday
    │   ├─→ This Week
    │   └─→ Older
    │
    ├─→ [Pull to Refresh]
    │   └─→ Reload Transactions
    │
    ├─→ [Tap Search Icon]
    │   └─→ Search Bar Appears
    │       └─→ Filter by Category/Amount/Notes
    │
    ├─→ [Tap Filter Icon]
    │   └─→ Filter Bottom Sheet
    │       ├─→ Date Range
    │       ├─→ Transaction Type (Income/Expense/All)
    │       ├─→ Category
    │       └─→ [Apply Filters]
    │           └─→ Update List
    │
    ├─→ [Tap Transaction]
    │   └─→ Transaction Details (Future)
    │       ├─→ View Full Details
    │       ├─→ [Edit] → Edit Transaction Screen
    │       └─→ [Delete] → Confirm Delete
    │           ├─→ Yes → Delete → Update List
    │           └─→ No → Close Dialog
    │
    ├─→ [Swipe Transaction Left]
    │   └─→ Delete Action
    │       └─→ Confirm Delete
    │
    └─→ Bottom Navigation
        ├─→ Home
        ├─→ History (Current)
        ├─→ Summary
        └─→ Settings
```

### 3.4 Monthly Summary Flow

```
Monthly Summary Screen
    │
    ├─→ [Select Month]
    │   ├─→ [Tap Previous Arrow]
    │   │   └─→ Load Previous Month Data
    │   └─→ [Tap Next Arrow]
    │       └─→ Load Next Month Data
    │
    ├─→ View Summary Cards
    │   ├─→ Total Income (Green)
    │   └─→ Total Expense (Red)
    │
    ├─→ View Expense Pie Chart
    │   ├─→ Category Breakdown
    │   └─→ [Tap Segment]
    │       └─→ Highlight Category
    │
    ├─→ View Category List
    │   ├─→ Category Icon
    │   ├─→ Category Name
    │   ├─→ Amount
    │   ├─→ Percentage
    │   └─→ Progress Bar
    │
    ├─→ [Tap Category]
    │   └─→ Navigate to History
    │       └─→ Filter by Selected Category & Month
    │
    └─→ Bottom Navigation
        ├─→ Home
        ├─→ History
        ├─→ Summary (Current)
        └─→ Settings
```

### 3.5 Settings Flow

```
Settings Screen
    │
    ├─→ Profile Section
    │   └─→ [Tap Profile]
    │       └─→ Profile Screen
    │           ├─→ View User Info
    │           └─→ [Edit Profile] (Future)
    │
    ├─→ Preferences Section
    │   ├─→ [Tap Currency]
    │   │   └─→ Currency Selector
    │   │       ├─→ Select Currency
    │   │       └─→ Save → Update All Amounts
    │   │
    │   ├─→ [Tap Theme]
    │   │   └─→ Theme Selector
    │   │       ├─→ Light
    │   │       ├─→ Dark
    │   │       └─→ System
    │   │           └─→ Apply Theme
    │   │
    │   └─→ [Tap Language] (Future)
    │       └─→ Language Selector
    │
    ├─→ About Section
    │   ├─→ [Tap Version]
    │   │   └─→ Show Version Info
    │   ├─→ [Tap Terms of Service]
    │   │   └─→ Terms Screen/WebView
    │   └─→ [Tap Privacy Policy]
    │       └─→ Privacy Screen/WebView
    │
    ├─→ [Tap Logout]
    │   └─→ Confirm Logout Dialog
    │       ├─→ Yes
    │       │   ├─→ Clear Auth State
    │       │   └─→ Navigate to Login
    │       └─→ No
    │           └─→ Stay on Settings
    │
    └─→ Bottom Navigation
        ├─→ Home
        ├─→ History
        ├─→ Summary
        └─→ Settings (Current)
```

---

## 4. State Transitions

### 4.1 Authentication States

```
Unauthenticated
    ↓ [Login/Register Success]
Authenticated
    ↓ [Logout]
Unauthenticated
```

### 4.2 Data States

```
Initial (Empty)
    ↓ [Load Data]
Loading
    ├─→ Success → Data Loaded
    └─→ Error → Error State
        └─→ [Retry] → Loading
```

### 4.3 Form States

```
Empty
    ↓ [User Input]
Editing
    ↓ [Validation]
    ├─→ Valid → Ready to Submit
    └─→ Invalid → Show Errors
        └─→ [Fix Errors] → Editing
```

---

## 5. User Interactions & Gestures

### 5.1 Touch Interactions

| Action | Gesture | Result |
|--------|---------|--------|
| Navigate | Tap | Open screen/item |
| Go Back | Tap back button | Previous screen |
| Delete | Swipe left | Delete confirmation |
| Refresh | Pull down | Reload data |
| Scroll | Vertical swipe | View more content |
| Select | Tap | Select item/option |
| Toggle | Tap switch | Change state |
| Input | Tap field | Open keyboard |
| Dismiss | Tap outside | Close dialog/sheet |

### 5.2 Button Actions

| Button Type | Action | Visual Feedback |
|-------------|--------|-----------------|
| Primary | Submit/Confirm | Ripple + Navigate |
| Secondary | Cancel/Alternative | Ripple + Action |
| Text | Link/Minor action | Ripple |
| Icon | Quick action | Ripple + Scale |
| FAB | Add transaction | Ripple + Rotate |

---

## 6. Navigation Patterns

### 6.1 Bottom Navigation

```
┌─────────────────────────────────┐
│         Screen Content          │
│                                 │
│                                 │
└─────────────────────────────────┘
┌─────────────────────────────────┐
│  Home  History  Summary  Settings│
└─────────────────────────────────┘
```

**Behavior:**
- Tap icon → Navigate to screen
- Current screen highlighted
- Maintains screen state on return
- Smooth transition (300ms)

### 6.2 Stack Navigation

```
Login → Dashboard → Add Transaction
  ↑         ↑              ↓
  └─────────┴──────────────┘
       (Back Navigation)
```

**Behavior:**
- New screen pushes onto stack
- Back button pops from stack
- Slide transition (300ms)
- State preserved on back

### 6.3 Modal Navigation

```
Current Screen
    ↓ (Overlay)
Bottom Sheet / Dialog
    ↓ (Dismiss)
Current Screen
```

**Behavior:**
- Slides up from bottom (bottom sheet)
- Fades in (dialog)
- Tap outside to dismiss
- Swipe down to dismiss (bottom sheet)

---

## 7. Error Handling Flows

### 7.1 Network/Database Error

```
Action Initiated
    ↓
Error Occurs
    ↓
Show Error Message (Toast/Snackbar)
    ↓
Provide Retry Option
    ├─→ [Retry] → Attempt Again
    └─→ [Dismiss] → Stay on Screen
```

### 7.2 Validation Error

```
Form Submission
    ↓
Validation Fails
    ↓
Show Inline Error Messages
    ↓
Highlight Invalid Fields
    ↓
User Corrects Input
    ↓
Real-time Validation
    ↓
Error Clears
```

### 7.3 Authentication Error

```
Login Attempt
    ↓
Invalid Credentials
    ↓
Show Error Message
    ↓
Clear Password Field
    ↓
User Re-enters Credentials
```

---

## 8. Loading States

### 8.1 Initial Load

```
Screen Opens
    ↓
Show Skeleton/Shimmer
    ↓
Load Data
    ↓
Fade In Content
```

### 8.2 Refresh

```
User Pulls Down
    ↓
Show Loading Indicator
    ↓
Reload Data
    ↓
Update Content
    ↓
Hide Indicator
```

### 8.3 Action Loading

```
User Taps Button
    ↓
Disable Button
    ↓
Show Loading Spinner
    ↓
Process Action
    ↓
Show Result
    ↓
Enable Button
```

---

## 9. Empty States

### 9.1 No Transactions

```
Transaction History Screen
    ↓
No Data Available
    ↓
Show Empty State
    ├─→ Illustration
    ├─→ "No transactions yet"
    ├─→ "Start tracking your finances"
    └─→ [Add Transaction Button]
        └─→ Add Transaction Screen
```

### 9.2 No Results (Search/Filter)

```
Apply Filter
    ↓
No Matches Found
    ↓
Show Empty State
    ├─→ Illustration
    ├─→ "No results found"
    ├─→ "Try adjusting your filters"
    └─→ [Clear Filters Button]
        └─→ Reset to All Transactions
```

---

## 10. Success Flows

### 10.1 Transaction Added

```
Save Transaction
    ↓
Success
    ↓
Show Success Toast
    ↓
Navigate to Dashboard
    ↓
Update Balance & Recent Transactions
```

### 10.2 Settings Updated

```
Change Setting
    ↓
Save Preference
    ↓
Show Success Toast
    ↓
Apply Change Immediately
```

---

## 11. Critical User Journeys

### Journey 1: First-Time User Registration

```
1. App Launch → Splash Screen
2. Splash → Login Screen
3. Tap "Register" → Register Screen
4. Fill Form (Name, Email, Password)
5. Tap "Register" → Validate → Create Account
6. Navigate to Dashboard
7. View Empty State
8. Tap FAB → Add Transaction Screen
9. Fill Transaction Details
10. Tap "Save" → Success
11. Return to Dashboard → View First Transaction
```

**Success Criteria:**
- User can complete registration in < 2 minutes
- Clear guidance at each step
- Immediate feedback on errors
- Smooth transitions

### Journey 2: Daily Transaction Entry

```
1. App Launch → Dashboard (Authenticated)
2. Tap FAB → Add Transaction Screen
3. Select Type (Income/Expense)
4. Enter Amount
5. Select Category
6. Confirm Date (Today - default)
7. Tap "Save" → Success
8. Return to Dashboard → See Updated Balance
```

**Success Criteria:**
- Complete in < 30 seconds
- Minimal taps (< 5)
- Clear visual feedback
- Default values speed up entry

### Journey 3: Monthly Review

```
1. Navigate to Summary (Bottom Nav)
2. View Current Month Summary
3. Review Pie Chart
4. Tap Category → View Transactions
5. Analyze Spending
6. Navigate Back
7. Change Month → View Previous Month
8. Compare Spending Patterns
```

**Success Criteria:**
- Easy to understand visualizations
- Quick month navigation
- Detailed category breakdown
- Smooth transitions

---

## 12. Accessibility Flows

### Screen Reader Navigation

```
Screen Opens
    ↓
Announce Screen Title
    ↓
Focus on First Interactive Element
    ↓
User Swipes Right → Next Element
    ↓
Announce Element Label & Type
    ↓
User Double Taps → Activate Element
```

### Keyboard Navigation (Future)

```
Tab → Next Focusable Element
Shift+Tab → Previous Element
Enter → Activate
Escape → Close/Back
```

---

## 13. Offline Behavior

```
User Action (No Network)
    ↓
Check Network Status
    ↓
Offline Mode
    ├─→ Read Operations → Use Local Database
    └─→ Write Operations → Save Locally
        └─→ (Future: Sync when online)
```

**Note:** Artaku MVP is fully offline, so network is not required.

---

## 14. Session Management

### Session Start
```
App Launch
    ↓
Check Secure Storage for Token
    ├─→ Token Found & Valid → Dashboard
    └─→ No Token/Invalid → Login Screen
```

### Session End
```
User Taps Logout
    ↓
Confirm Logout
    ↓
Clear Secure Storage
    ↓
Clear App State
    ↓
Navigate to Login
```

### Session Timeout (Future)
```
User Inactive (30 minutes)
    ↓
Lock Screen
    ↓
Require Re-authentication
```

---

## 15. Data Flow Summary

```
User Input
    ↓
Presentation Layer (UI)
    ↓
Provider (State Management)
    ↓
Use Case (Business Logic)
    ↓
Repository (Data Access)
    ↓
Service (Database/Storage)
    ↓
SQLite Database
    ↓
Return Data
    ↓
Update UI
```

---

## 16. Screen Transition Matrix

| From Screen | To Screen | Trigger | Transition |
|-------------|-----------|---------|------------|
| Splash | Login | Auto (not auth) | Fade |
| Splash | Dashboard | Auto (auth) | Fade |
| Login | Register | Tap link | Slide Left |
| Login | Dashboard | Success | Fade |
| Register | Login | Tap link | Slide Right |
| Register | Dashboard | Success | Fade |
| Dashboard | Add Transaction | Tap FAB | Slide Up |
| Dashboard | History | Bottom Nav | Fade |
| Dashboard | Summary | Bottom Nav | Fade |
| Dashboard | Settings | Bottom Nav | Fade |
| Add Transaction | Dashboard | Save/Cancel | Slide Down |
| Any Screen | Login | Logout | Fade + Clear Stack |

---

## 17. Quick Reference: Screen Purposes

| Screen | Primary Purpose | Key Actions |
|--------|----------------|-------------|
| Splash | Brand & Load | Auto-navigate |
| Login | Authentication | Login, Register link |
| Register | Account Creation | Register, Login link |
| Dashboard | Overview | View balance, Add transaction |
| Add Transaction | Data Entry | Save transaction |
| History | View All | Search, Filter, Delete |
| Summary | Analytics | View charts, Change month |
| Settings | Configuration | Change theme, Currency, Logout |
| Profile | User Info | View details, Edit (future) |

---

**Document Version:** 1.0  
**Last Updated:** December 21, 2025  
**Status:** Complete
