# Artaku - Design Specification Document

## 1. Design Philosophy

Artaku embodies a **minimalist, calming, and user-centric** design philosophy. Every element serves a purpose, and the interface prioritizes clarity and ease of use over complexity.

### Core Principles

1. **Simplicity First**: Remove unnecessary elements; keep only what adds value
2. **Visual Hierarchy**: Guide users naturally through content with size, color, and spacing
3. **Consistency**: Maintain uniform patterns across all screens and interactions
4. **Accessibility**: Ensure readability, contrast, and touch target sizes meet standards
5. **Delight**: Add subtle animations and transitions that feel natural and responsive

---

## 2. Color System

### Primary Palette

```
Primary Blue
- Primary:       #4A90E2  (Soft, trustworthy blue)
- Primary Light: #7AB8F5  (Lighter variant for hover/active states)
- Primary Dark:  #2E5F8F  (Darker variant for emphasis)

Usage: Primary actions, links, key UI elements, branding
```

### Secondary Palette

```
Emerald Green
- Secondary:       #50C878  (Fresh, positive green)
- Secondary Light: #7FD99A  (Lighter variant)
- Secondary Dark:  #3A9B5C  (Darker variant)

Usage: Income indicators, success states, positive actions
```

### Semantic Colors

```
Income:   #50C878  (Green - positive financial movement)
Expense:  #E74C3C  (Soft Red - spending indicator)
Warning:  #F39C12  (Amber - caution)
Error:    #E74C3C  (Red - errors and destructive actions)
Success:  #27AE60  (Green - confirmations)
Info:     #3498DB  (Blue - informational messages)
```

### Neutral Palette

#### Light Theme
```
Background:     #F8F9FA  (Soft off-white)
Surface:        #FFFFFF  (Pure white for cards)
Text Primary:   #212529  (Near black for readability)
Text Secondary: #6C757D  (Gray for supporting text)
Border:         #DEE2E6  (Light gray for dividers)
Disabled:       #ADB5BD  (Medium gray for inactive elements)
```

#### Dark Theme
```
Background:     #1A1D23  (Deep dark blue-gray)
Surface:        #2C2F36  (Elevated dark surface)
Text Primary:   #F8F9FA  (Off-white for readability)
Text Secondary: #ADB5BD  (Light gray for supporting text)
Border:         #3E4148  (Subtle border)
Disabled:       #6C757D  (Muted gray)
```

### Category Colors

```
Food & Dining:    #E67E22  (Orange)
Transportation:   #3498DB  (Blue)
Shopping:         #E74C3C  (Red)
Entertainment:    #9B59B6  (Purple)
Bills & Utilities:#F39C12  (Amber)
Healthcare:       #1ABC9C  (Teal)
Education:        #2ECC71  (Green)
Salary:           #4A90E2  (Blue)
Investment:       #27AE60  (Dark Green)
Other:            #95A5A6  (Gray)
```

---

## 3. Typography

### Font Family

**Primary Font:** Inter (Google Fonts)
- Modern, highly legible sans-serif
- Excellent readability at all sizes
- Professional and friendly appearance

**Fallback:** System fonts (Roboto on Android, SF Pro on iOS)

### Type Scale

```
Display Large
- Size: 57sp
- Weight: Regular (400)
- Line Height: 64sp
- Letter Spacing: -0.25sp
- Usage: Splash screen, major headings

Display Medium
- Size: 45sp
- Weight: Regular (400)
- Line Height: 52sp
- Letter Spacing: 0sp

Display Small
- Size: 36sp
- Weight: Regular (400)
- Line Height: 44sp
- Letter Spacing: 0sp

Headline Large
- Size: 32sp
- Weight: Bold (700)
- Line Height: 40sp
- Letter Spacing: -0.5sp
- Usage: Screen titles, major sections

Headline Medium
- Size: 28sp
- Weight: SemiBold (600)
- Line Height: 36sp
- Letter Spacing: 0sp

Headline Small
- Size: 24sp
- Weight: SemiBold (600)
- Line Height: 32sp
- Letter Spacing: 0sp
- Usage: Section headers

Title Large
- Size: 22sp
- Weight: Medium (500)
- Line Height: 28sp
- Letter Spacing: 0sp

Title Medium
- Size: 16sp
- Weight: Medium (500)
- Line Height: 24sp
- Letter Spacing: 0.15sp
- Usage: Card titles, list headers

Title Small
- Size: 14sp
- Weight: Medium (500)
- Line Height: 20sp
- Letter Spacing: 0.1sp

Body Large
- Size: 16sp
- Weight: Regular (400)
- Line Height: 24sp
- Letter Spacing: 0.5sp
- Usage: Primary body text

Body Medium
- Size: 14sp
- Weight: Regular (400)
- Line Height: 20sp
- Letter Spacing: 0.25sp
- Usage: Secondary body text, descriptions

Body Small
- Size: 12sp
- Weight: Regular (400)
- Line Height: 16sp
- Letter Spacing: 0.4sp

Label Large
- Size: 14sp
- Weight: Medium (500)
- Line Height: 20sp
- Letter Spacing: 0.1sp
- Usage: Button text

Label Medium
- Size: 12sp
- Weight: Medium (500)
- Line Height: 16sp
- Letter Spacing: 0.5sp
- Usage: Form labels

Label Small
- Size: 11sp
- Weight: Medium (500)
- Line Height: 16sp
- Letter Spacing: 0.5sp
- Usage: Captions, timestamps
```

---

## 4. Spacing System

### Base Unit: 4px

```
xxs:  2px   (0.5 × base)
xs:   4px   (1 × base)
sm:   8px   (2 × base)
md:   16px  (4 × base)
lg:   24px  (6 × base)
xl:   32px  (8 × base)
xxl:  48px  (12 × base)
xxxl: 64px  (16 × base)
```

### Usage Guidelines

- **Component Padding**: md (16px) for most components
- **Card Padding**: md to lg (16-24px)
- **Screen Padding**: md to lg (16-24px)
- **Section Spacing**: lg to xl (24-32px)
- **Element Spacing**: sm to md (8-16px)
- **Tight Spacing**: xs to sm (4-8px)

---

## 5. Elevation & Shadows

### Material Design 3 Elevation Levels

```
Level 0 (Flat)
- Elevation: 0dp
- Shadow: None
- Usage: Background, flat surfaces

Level 1 (Subtle)
- Elevation: 1dp
- Shadow: 0px 1px 2px rgba(0, 0, 0, 0.05)
- Usage: Cards at rest

Level 2 (Raised)
- Elevation: 2dp
- Shadow: 0px 2px 4px rgba(0, 0, 0, 0.08)
- Usage: Raised cards, buttons

Level 3 (Floating)
- Elevation: 4dp
- Shadow: 0px 4px 8px rgba(0, 0, 0, 0.12)
- Usage: Floating action buttons, dropdowns

Level 4 (Modal)
- Elevation: 8dp
- Shadow: 0px 8px 16px rgba(0, 0, 0, 0.16)
- Usage: Dialogs, bottom sheets

Level 5 (Overlay)
- Elevation: 16dp
- Shadow: 0px 16px 32px rgba(0, 0, 0, 0.20)
- Usage: Navigation drawer, modal overlays
```

---

## 6. Border Radius

```
Small:  4px   - Chips, small buttons
Medium: 8px   - Standard buttons, input fields
Large:  12px  - Cards, containers
XLarge: 16px  - Large cards, bottom sheets
Round:  24px  - FABs, pill buttons
Circle: 50%   - Avatars, icon buttons
```

---

## 7. Component Specifications

### 7.1 Buttons

#### Primary Button
```
Background: Primary (#4A90E2)
Text: White (#FFFFFF)
Height: 48px
Padding: 16px horizontal
Border Radius: 8px
Elevation: 2dp
Font: Label Large (14sp, Medium)

States:
- Hover: Primary Light (#7AB8F5)
- Pressed: Primary Dark (#2E5F8F)
- Disabled: Disabled (#ADB5BD), opacity 0.5
```

#### Secondary Button
```
Background: Transparent
Border: 1px solid Primary (#4A90E2)
Text: Primary (#4A90E2)
Height: 48px
Padding: 16px horizontal
Border Radius: 8px
Elevation: 0dp
Font: Label Large (14sp, Medium)
```

#### Text Button
```
Background: Transparent
Text: Primary (#4A90E2)
Height: 40px
Padding: 12px horizontal
Border Radius: 4px
Font: Label Large (14sp, Medium)
```

#### Floating Action Button (FAB)
```
Background: Primary (#4A90E2)
Icon: White (#FFFFFF)
Size: 56px × 56px
Border Radius: 28px (circle)
Elevation: 6dp
Icon Size: 24px
```

### 7.2 Input Fields

#### Text Field
```
Height: 56px
Padding: 16px horizontal, 16px vertical
Border: 1px solid Border (#DEE2E6)
Border Radius: 8px
Background: Surface (#FFFFFF)
Text: Body Large (16sp)
Label: Label Medium (12sp), positioned above or floating

States:
- Focus: Border color Primary (#4A90E2), 2px width
- Error: Border color Error (#E74C3C)
- Disabled: Background Disabled (#F8F9FA), opacity 0.6

Helper Text: Body Small (12sp), Text Secondary
Error Text: Body Small (12sp), Error color
```

#### Search Field
```
Height: 48px
Padding: 12px horizontal
Border Radius: 24px (pill shape)
Background: Surface (#F8F9FA)
Icon: Leading search icon (20px)
Text: Body Medium (14sp)
```

### 7.3 Cards

#### Standard Card
```
Background: Surface (#FFFFFF)
Border Radius: 12px
Elevation: 1dp
Padding: 16px
Margin: 8px (between cards)

Hover: Elevation 2dp
Pressed: Elevation 0dp
```

#### Balance Card (Dashboard)
```
Background: Gradient (Primary to Primary Light)
Border Radius: 16px
Elevation: 2dp
Padding: 24px
Height: 160px

Content:
- Title: Title Medium, White
- Amount: Headline Large, White, Bold
- Icon: 32px, White, opacity 0.8
```

#### Summary Card
```
Background: Surface (#FFFFFF)
Border: 1px solid Border (#DEE2E6)
Border Radius: 12px
Padding: 16px
Min Height: 80px

Left Accent: 4px colored bar (Income: Green, Expense: Red)
```

#### Transaction Card
```
Background: Surface (#FFFFFF)
Border Radius: 8px
Padding: 12px 16px
Height: 72px
Elevation: 0dp (flat)
Border Bottom: 1px solid Border (#DEE2E6)

Layout:
- Leading: Category icon (40px circle)
- Title: Body Large (16sp, Medium)
- Subtitle: Body Small (12sp, Secondary)
- Trailing: Amount (Title Medium, colored by type)
```

### 7.4 Icons

#### Sizes
```
Small:    16px
Standard: 24px
Large:    32px
XLarge:   48px
```

#### Category Icons
```
Size: 24px
Container: 40px circle
Background: Category color with 0.1 opacity
Icon Color: Category color
```

### 7.5 Lists

#### List Item
```
Height: 72px (two-line), 56px (one-line)
Padding: 16px horizontal
Divider: 1px solid Border (#DEE2E6)

Leading Element: 40px (icon or avatar)
Content Spacing: 16px between elements
Trailing Element: Right-aligned
```

### 7.6 Navigation

#### Bottom Navigation Bar
```
Height: 80px
Background: Surface (#FFFFFF)
Elevation: 8dp
Border Top: 1px solid Border (#DEE2E6)

Items: 4 items
Item Spacing: Equal distribution
Icon Size: 24px
Label: Label Small (11sp)

States:
- Active: Primary color, Label visible
- Inactive: Text Secondary, Label visible
```

#### App Bar
```
Height: 64px
Background: Surface (#FFFFFF)
Elevation: 0dp (with border) or 2dp
Padding: 16px horizontal
Title: Title Large (22sp, Medium)
Icon Buttons: 48px touch target, 24px icon
```

### 7.7 Dialogs & Bottom Sheets

#### Dialog
```
Width: 280px (mobile)
Border Radius: 28px
Background: Surface (#FFFFFF)
Elevation: 24dp
Padding: 24px

Title: Headline Small (24sp)
Content: Body Medium (14sp)
Actions: Right-aligned, 8px spacing
```

#### Bottom Sheet
```
Border Radius: 28px (top corners only)
Background: Surface (#FFFFFF)
Elevation: 16dp
Padding: 24px
Handle: 32px × 4px, centered, Border color
```

---

## 8. Animation & Motion

### Duration

```
Fast:     100ms  - Micro-interactions, icon changes
Normal:   200ms  - Standard transitions, button states
Medium:   300ms  - Screen transitions, card animations
Slow:     400ms  - Complex animations, page transitions
```

### Easing Curves

```
Standard:     cubic-bezier(0.4, 0.0, 0.2, 1)  - Most animations
Decelerate:   cubic-bezier(0.0, 0.0, 0.2, 1)  - Enter animations
Accelerate:   cubic-bezier(0.4, 0.0, 1, 1)    - Exit animations
Sharp:        cubic-bezier(0.4, 0.0, 0.6, 1)  - Temporary elements
```

### Animation Guidelines

1. **Button Press**: Scale 0.95, duration 100ms
2. **Card Tap**: Elevation change, duration 200ms
3. **Screen Transition**: Slide + fade, duration 300ms
4. **List Item Appear**: Fade + slide up, duration 200ms, stagger 50ms
5. **FAB**: Scale + rotate on press, duration 200ms
6. **Loading**: Circular progress, indeterminate
7. **Success**: Checkmark animation, duration 400ms

---

## 9. Iconography

### Icon Style
- **Style**: Outlined (Material Icons Outlined)
- **Weight**: 400 (Regular)
- **Grade**: 0 (Standard)
- **Optical Size**: 24px

### Core Icons

```
Navigation:
- Home: home_outlined
- History: history
- Summary: bar_chart
- Settings: settings_outlined

Actions:
- Add: add
- Edit: edit_outlined
- Delete: delete_outlined
- Search: search
- Filter: filter_list
- Close: close
- Back: arrow_back
- Forward: arrow_forward

Financial:
- Income: trending_up
- Expense: trending_down
- Wallet: account_balance_wallet
- Money: attach_money
- Calendar: calendar_today

Categories:
- Food: restaurant
- Transport: directions_car
- Shopping: shopping_bag
- Entertainment: movie
- Bills: receipt_long
- Healthcare: local_hospital
- Education: school
- Salary: work
- Investment: trending_up
- Other: more_horiz

Status:
- Success: check_circle
- Error: error
- Warning: warning
- Info: info
```

---

## 10. Accessibility

### Color Contrast

All text must meet WCAG AA standards:
- Normal text (< 18sp): Contrast ratio ≥ 4.5:1
- Large text (≥ 18sp): Contrast ratio ≥ 3:1
- UI components: Contrast ratio ≥ 3:1

### Touch Targets

- Minimum size: 48px × 48px
- Recommended: 56px × 56px for primary actions
- Spacing between targets: ≥ 8px

### Text Sizing

- Minimum text size: 12sp
- Body text: 14-16sp
- Allow system font scaling up to 200%

### Screen Reader Support

- All interactive elements must have semantic labels
- Provide meaningful content descriptions
- Announce state changes
- Support navigation shortcuts

---

## 11. Responsive Breakpoints

```
Small Phone:   < 360dp
Phone:         360dp - 600dp
Large Phone:   600dp - 840dp
Tablet:        840dp+
```

### Layout Adaptations

- **Phone**: Single column, full-width cards
- **Large Phone**: Single column, max-width cards (600dp)
- **Tablet**: Two columns where appropriate, side navigation

---

## 12. Empty States

### Components

```
Illustration: 120px × 120px, centered
Title: Headline Small (24sp), centered
Description: Body Medium (14sp), centered, Text Secondary
Action Button: Primary button (optional)
Spacing: 24px between elements
```

### Messages

- **No Transactions**: "No transactions yet" / "Start tracking your finances"
- **No Results**: "No results found" / "Try adjusting your filters"
- **Error**: "Something went wrong" / "Please try again"

---

## 13. Loading States

### Skeleton Screens

Use for:
- Transaction lists
- Dashboard cards
- Summary charts

Style:
- Background: Border color (#DEE2E6)
- Shimmer: Linear gradient animation
- Border Radius: Match component
- Duration: 1.5s loop

### Progress Indicators

**Circular (Indeterminate)**
- Size: 40px
- Color: Primary (#4A90E2)
- Stroke Width: 4px

**Linear (Determinate)**
- Height: 4px
- Color: Primary (#4A90E2)
- Background: Border (#DEE2E6)

---

## 14. Error States

### Inline Errors
```
Position: Below input field
Color: Error (#E74C3C)
Font: Body Small (12sp)
Icon: error_outline (16px)
```

### Toast/Snackbar
```
Background: Surface (#2C2F36)
Text: White (#FFFFFF)
Height: 48px
Border Radius: 8px
Elevation: 6dp
Duration: 4s (short), 10s (long)
Position: Bottom, 16px margin
```

### Error Page
```
Illustration: 200px × 200px
Title: Headline Medium (28sp)
Description: Body Large (16sp)
Action: Primary button
```

---

## 15. Success States

### Confirmation
```
Icon: check_circle (48px, Success color)
Title: Headline Small (24sp)
Message: Body Medium (14sp)
Animation: Scale + fade in, 400ms
```

### Toast
```
Background: Success (#27AE60)
Text: White (#FFFFFF)
Icon: check (20px)
Duration: 3s
```

---

## 16. Design Checklist

Before finalizing any screen, verify:

- [ ] Follows color system (no arbitrary colors)
- [ ] Uses typography scale (no custom sizes)
- [ ] Maintains spacing system (4px grid)
- [ ] Meets contrast requirements (WCAG AA)
- [ ] Touch targets ≥ 48px
- [ ] Consistent border radius
- [ ] Proper elevation levels
- [ ] Includes all states (default, hover, pressed, disabled, error)
- [ ] Has loading state
- [ ] Has empty state
- [ ] Has error state
- [ ] Responsive layout
- [ ] Accessible labels
- [ ] Smooth animations

---

**Document Version:** 1.0  
**Last Updated:** December 21, 2025  
**Status:** Final
