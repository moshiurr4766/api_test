# 🎨 Quick Reference - AI Challenge Generator UI

## 📱 Screen Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                   SCREEN 1: AI Challenge Generator              │
│                           (Step 1/3)                            │
├─────────────────────────────────────────────────────────────────┤
│  ← | AI Challenge Generator                              |icon| │ ← Top Bar
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│                    [1]   [2]   [3]                              │ ← Step Indicator
│                    ↑     ↓     ↓                                │
│                  Round 1/3                                      │
│                                                                 │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │ [AI] AI Assistant                                       │   │ ← Assistant Card
│  │ ┌─────────────────────────────────────────────────────┐ │   │
│  │ │ What specific challenges are you currently         │ │   │ ← Question
│  │ │ facing in your business?                           │ │   │
│  │ └─────────────────────────────────────────────────────┘ │   │
│  └─────────────────────────────────────────────────────────┘   │
│                                                                 │
│  Your Answer                                                    │ ← Label
│  ┌─────────────────────────────────────────────────────────┐   │
│  │ Type here…                                              │   │ ← Input Field
│  │                                                          │   │ (multiline)
│  │                                                          │   │
│  └─────────────────────────────────────────────────────────┘   │
│                                                                 │
│                                                                 │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │                     Next                               │   │ ← Button
│  └─────────────────────────────────────────────────────────┘   │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘

COLORS:
├─ Status Bar: Light Gray
├─ Background: Pure White (#FFFDFFF)
├─ Step Active: Teal (#47E0E7)
├─ Step Inactive: Light Gray (#F0F0F0)
├─ Text: Dark Charcoal (#2C2C2C)
├─ Card Border: Border Gray (#E5E5E5)
└─ Button: Teal (#47E0E7)

SPACING:
├─ Top padding: 16px
├─ Side padding: 16px
├─ Step gap: 8px
├─ Section gap: 24px
└─ Bottom button: 20px padding
```

---

## 📐 Component Measurements

### Phone Frame (Desktop View)
```
Width:  280px
Height: 560px
Border: 8px gray
Radius: 40px
Shadow: Large (offset 8px, blur 16px)
```

### Buttons
```
Height: 50px (14px padding vertical)
Radius: 16px
Width: Full available
Font: 15px, w600
Color: White on Teal
```

### Input Fields
```
Height: 44px+ (content dependent)
Padding: 12px all sides
Radius: 12px
Border: 1px gray (#E5E5E5)
Focus Border: 2px teal (#47E0E7)
```

### Cards
```
Radius: 12px
Padding: 16px
Border: 1px gray (#E5E5E5)
Shadow: Small
```

---

## 🎭 State Diagram

```
                    ┌──────────┐
                    │  START   │
                    └────┬─────┘
                         │
                         ▼
            ┌────────────────────────┐
            │  STEP 1 QUESTION       │
            │  What challenges?      │
            └────┬──────────────┬────┘
            [Back]            [Next]
                 ▼              ▼
            Previous      Step 2
                 ▲
                 │
            ┌────┴──────────────┐
            │  STEP 2 QUESTION  │
            │  Impact & team?   │
            └────┬──────────────┬────┘
                 │              │
              [Back]         [Next]
                 ▼              ▼
            Step 1         Step 3
                 ▲
                 │
            ┌────┴──────────────┐
            │  STEP 3 QUESTION  │
            │  Goals?           │
            └────┬──────────────┬────┘
                 │              │
              [Back]         [Next]
                 ▼              ▼
            Step 2         Generate
                 ▲
                 │
            ┌────┴──────────────┐
            │  LOADING          │  ⟳ Generating...
            │  CHALLENGE        │
            └────┬──────────────┘
                 │ (800ms delay)
                 ▼
            ┌────────────────────────┐
            │  STEP 4: RESULT        │
            │  Challenge Generated   │
            │  [Form Fields]         │
            └────┬──────────────┬────┘
                 │              │
            [Start Over]    [Apply]
                 ▼              ▼
              Reset      Submitting
                 ▲              │
                 │              ▼
                 │         ┌────────────────┐
                 │         │  STEP 5 SUCCESS│
                 │         │  Congrats!     │
                 └────────→│  [See Challs]  │
                           └────────────────┘
```

---

## 🌈 Color Palette Reference

```
┌──────────────────────────────────────────────────────────┐
│ PRIMARY TEAL                                             │
│ #47E0E7 ████████████████████████████                     │
│ Used for: Buttons, active steps, icons, focus states    │
└──────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────┐
│ BACKGROUND WHITE                                         │
│ #FFFDFFF ████████████████████████████                    │
│ Used for: Main background, cards                        │
└──────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────┐
│ TEXT CHARCOAL                                            │
│ #2C2C2C ████████████████████████████                     │
│ Used for: All text content                              │
└──────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────┐
│ LIGHT GRAY ACCENT                                        │
│ #F0F0F0 ████████████████████████████                     │
│ Used for: Input backgrounds, inactive elements          │
└──────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────┐
│ BORDER GRAY                                              │
│ #E5E5E5 ████████████████████████████                     │
│ Used for: Input borders, dividers                       │
└──────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────┐
│ DARK CHARCOAL BG (DESKTOP)                              │
│ #1F2937 ████████████████████████████                     │
│ Used for: Desktop background behind phone frames        │
└──────────────────────────────────────────────────────────┘
```

---

## 📏 Spacing Grid (8px base)

```
4px  (spacing4)   ← Extra small gaps
6px  (spacing6)   ← Small gaps
8px  (spacing8)   ← Default small spacing
12px (spacing12)  ← Form input padding
14px (spacing14)  ← Button padding
16px (spacing16)  ← Default padding
20px (spacing20)  ← Section gaps
24px (spacing24)  ← Large section gaps
32px (spacing32)  ← Layout margins
```

---

## 🔤 Typography Hierarchy

```
H1 (24px, w700) ─ "AI Challenge Generator"
                 Page titles, main headings

H2 (20px, w700) ─ "Challenge Generated"
                 Section titles

H3 (18px, w700) ─ Card titles
                 Feature headlines

LABEL (14px, w600) ─ "Your Answer"
                    Form labels, navigation

BODY (13px, w400) ─ "What specific challenges..."
                   Main content, descriptions

CAPTION (12px, w500) ─ "Round 1/3"
                      Helper text, statuses

All fonts: Google Fonts Poppins
```

---

## 🎯 Interactive States

### Button States
```
DEFAULT      ┌─────────────┐
             │   Button    │ bg: Teal
             └─────────────┘

HOVER        ┌─────────────┐
             │   Button    │ bg: Dark Teal
             └─────────────┘ shadow: small

ACTIVE       ┌─────────────┐
             │   Button    │ bg: Teal
             └─────────────┘ opacity: 0.9

DISABLED     ┌─────────────┐
             │   Button    │ bg: Teal @ 55%
             └─────────────┘ opacity: 0.7
```

### Input States
```
IDLE         Border: Gray (#E5E5E5)
             Bg: Light Gray (#F8F8F8)

FOCUS        Border: Teal (#47E0E7) - 2px
             Bg: White (#FFFDFFF)

FILLED       Border: Teal (#47E0E7) - 1px
             Bg: White (#FFFDFFF)

ERROR*       Border: Red (#EF4444)
             Bg: Light Red (#FEE2E2)
             *When validation added
```

---

## 📱 Responsive Breakpoints

### Mobile (< 800px)
```
Layout:      Single column, full width
Navigation:  Sequential (buttons)
Padding:     16px horizontal
View:        Full screen height
Transition:  Fade between screens
```

### Desktop (>= 800px)
```
Layout:      5 phones side-by-side
Frames:      280x560px each
Spacing:     32px between
Padding:     24px around
Bg Color:    Dark charcoal
Transition:  Horizontal scroll
```

---

## 🧩 Component Library Quick Access

### StepIndicator
```dart
StepIndicator(
  totalSteps: 3,
  currentStep: 1,
  roundText: 'Round 1/3',
)
```

### AssistantCard
```dart
AssistantCard(
  questionText: 'Your question here...',
)
```

### CustomInputField
```dart
CustomInputField(
  label: 'Your Answer',
  hintText: 'Type here…',
  isMultiline: true,
  maxLines: 5,
  onChanged: (value) => controller.answer.value = value,
)
```

### CustomText
```dart
CustomText(
  text: 'Display Text',
  fontSize: 14,
  fontWeight: FontWeight.w600,
  color: AppColors.textColor,
)
```

### PhoneFrame
```dart
PhoneFrame(
  label: 'Screen Label',
  child: YourScreenWidget(),
)
```

---

## 🔄 Animation Timings

```
Fast:      200ms  ← Button feedback, quick actions
Normal:    300ms  ← Screen transitions, state changes
Slow:      600ms  ← Loading animations, major changes

Curve:     easeInOut (smooth, natural movement)
```

---

## ✅ Checklist Before Launch

- [ ] All screens display correctly on mobile
- [ ] All screens display correctly on tablet/desktop
- [ ] Colors match design system hex codes
- [ ] Typography sizes and weights match specs
- [ ] Spacing follows 8px grid
- [ ] Buttons are 44px+ touch targets
- [ ] Form fields have proper focus states
- [ ] Loading states show properly
- [ ] Success modal displays
- [ ] Navigation flows work correctly
- [ ] No console errors or warnings
- [ ] GetX observables update UI properly

---

## 📞 Quick Customization

### Change Primary Color
`lib/core/const/app_colors.dart` → Line ~2
```dart
static const Color primaryColor = Color(0xFF47E0E7);
```

### Change Questions
`lib/feature/auth/controller/ai_generate_controller.dart` → questions list
```dart
final List<String> questions = [
  'Your question 1',
  'Your question 2',
  'Your question 3',
];
```

### Adjust Spacing
`lib/core/const/design_constants.dart` → spacing constants
```dart
static const double spacing16 = 16.0;
```

### Add Form Field
`lib/feature/auth/ui/screens/challenge_result_screen.dart` → Add CustomInputField widget

---

## 🎉 You're All Set!

This quick reference covers:
✓ Screen layouts and components
✓ Color and typography systems
✓ Spacing and measurements
✓ Component library
✓ State management flow
✓ Responsive behavior
✓ Customization points

**Ready to build, customize, and deploy!**

---

*Last Updated: January 2025*
*Framework: Flutter + GetX*
*Design: Professional SaaS/AI Product Aesthetic*
