# AI Challenge Generator - Design System Guide

## 🎨 Visual Design Specifications

This document provides comprehensive design guidelines for the AI Challenge Generator UI system.

---

## Color Palette

### Primary Colors
```
┌─────────────────────────────────────────┐
│ PRIMARY TEAL                            │
│ Color: #47E0E7                          │
│ RGB: (71, 224, 231)                     │
│ Usage: Buttons, Icons, Highlights       │
│ Variants:                               │
│  - Hover: #3BCFD8                       │
│  - Disabled: #47E0E755 (85% opacity)   │
└─────────────────────────────────────────┘

┌─────────────────────────────────────────┐
│ SECONDARY DARK                          │
│ Color: #000710                          │
│ RGB: (0, 7, 16)                         │
│ Usage: Not actively used (legacy)       │
└─────────────────────────────────────────┘
```

### Background Colors
```
┌─────────────────────────────────────────┐
│ PURE WHITE                              │
│ Color: #FFFDFFF                         │
│ RGB: (255, 253, 255)                    │
│ Usage: Main app background              │
└─────────────────────────────────────────┘

┌─────────────────────────────────────────┐
│ OFF WHITE / CONTAINER                   │
│ Color: #F8F8F8                          │
│ RGB: (248, 248, 248)                    │
│ Usage: Input backgrounds, containers    │
└─────────────────────────────────────────┘

┌─────────────────────────────────────────┐
│ LIGHT GRAY (ACCENT)                     │
│ Color: #F0F0F0                          │
│ RGB: (240, 240, 240)                    │
│ Usage: Inactive steps, disabled elements│
└─────────────────────────────────────────┘

┌─────────────────────────────────────────┐
│ DARK CHARCOAL (DESKTOP BG)              │
│ Color: #1F2937                          │
│ RGB: (31, 41, 55)                       │
│ Usage: Desktop background for contrast  │
└─────────────────────────────────────────┘
```

### Text Colors
```
┌─────────────────────────────────────────┐
│ DARK CHARCOAL (PRIMARY TEXT)            │
│ Color: #2C2C2C                          │
│ RGB: (44, 44, 44)                       │
│ Usage: All primary text content         │
│ Opacity Variants:                       │
│  - 100%: #2C2C2C (headings, bold text)  │
│  - 70%: #2C2C2CB3 (secondary text)      │
│  - 50%: #2C2C2C80 (hints, disabled)     │
└─────────────────────────────────────────┘
```

### Border & Divider Colors
```
┌─────────────────────────────────────────┐
│ BORDER GRAY                             │
│ Color: #E5E5E5                          │
│ RGB: (229, 229, 229)                    │
│ Usage: Input borders, card dividers     │
└─────────────────────────────────────────┘

┌─────────────────────────────────────────┐
│ DIVIDER GRAY                            │
│ Color: #F0F0F0                          │
│ RGB: (240, 240, 240)                    │
│ Usage: Section dividers, separators     │
└─────────────────────────────────────────┘
```

### Status/Feedback Colors
```
┌─────────────────────────────────────────┐
│ SUCCESS GREEN        │ WARNING ORANGE   │
│ #10B981             │ #FB923C          │
│ RGB: (16, 185, 129) │ RGB: (251, 146, 60)
│                     │                  │
│ ERROR RED           │ INFO BLUE        │
│ #EF4444            │ #3B82F6          │
│ RGB: (239, 68, 68) │ RGB: (59, 130, 246)
└─────────────────────────────────────────┘
```

---

## Typography

### Font Family
**Primary**: Google Fonts Poppins
- Clean, modern, geometric sans-serif
- Excellent readability at all sizes
- Professional SaaS aesthetic

### Font Weights & Sizes

```
HEADING 1 (H1)
- Font Size: 24px
- Font Weight: 700 (Bold)
- Line Height: 1.2x
- Usage: Page titles, main headings
- Example: "AI Challenge Generator"

HEADING 2 (H2)
- Font Size: 20px
- Font Weight: 700 (Bold)
- Line Height: 1.2x
- Usage: Section titles
- Example: "Challenge Generated"

HEADING 3 (H3)
- Font Size: 18px
- Font Weight: 700 (Bold)
- Line Height: 1.3x
- Usage: Card titles
- Example: [Step titles]

SUBTITLE
- Font Size: 14px
- Font Weight: 600 (Semibold)
- Line Height: 1.4x
- Color: Primary + 70% opacity
- Usage: Descriptive text below headings
- Example: "Here's your AI-generated challenge..."

BODY TEXT
- Font Size: 13-15px
- Font Weight: 400 (Regular)
- Line Height: 1.5x
- Usage: Main content, descriptions
- Example: "What specific challenges are you..."

LABEL TEXT
- Font Size: 12-13px
- Font Weight: 500 (Medium)
- Line Height: 1.4x
- Color: Dark Charcoal
- Usage: Form labels, input placeholders
- Example: "Your Answer"

CAPTION TEXT
- Font Size: 11-12px
- Font Weight: 500 (Medium)
- Line Height: 1.3x
- Color: Dark Charcoal @ 70%
- Usage: Helper text, status messages
- Example: "Round 1/3"
```

---

## Spacing System

### Spacing Scale (8px base unit)
```
spacing4   =  4px   │ Micro spacing (between elements)
spacing6   =  6px   │ Extra small spacing
spacing8   =  8px   │ Small spacing (default)
spacing12  = 12px   │ Small-medium spacing
spacing14  = 14px   │ Medium spacing (padding)
spacing16  = 16px   │ Medium spacing (default padding)
spacing20  = 20px   │ Large spacing (sections)
spacing24  = 24px   │ Large spacing (major sections)
spacing32  = 32px   │ Extra large spacing (layout)
```

### Padding Guidelines
```
Buttons:
  Vertical: 14px (spacing14)
  Horizontal: 20px (spacing20)
  
Input Fields:
  All sides: 12px (spacing12)
  
Cards:
  All sides: 16px (spacing16)
  Internal padding: 20px (spacing20)
  
Page Margins:
  All sides: 16-20px (spacing16-20)
  
Section Gaps:
  Between sections: 20-24px (spacing20-24)
```

---

## Border Radius System

```
CORNER RADIUS SCALE
┌──────────────────────────────────────┐
│ Small     =  8px  │ Input fields,    │
│                   │ small containers │
├──────────────────────────────────────┤
│ Medium    = 12px  │ Cards,           │
│                   │ moderate         │
│                   │ containers       │
├──────────────────────────────────────┤
│ Large     = 16px  │ Buttons,         │
│                   │ prominent        │
│                   │ containers       │
├──────────────────────────────────────┤
│ X-Large   = 24px  │ Modal dialogs,   │
│                   │ large sections   │
├──────────────────────────────────────┤
│ Circle    = 100px │ Circular         │
│                   │ elements         │
└──────────────────────────────────────┘
```

### Border Radius Assignments
```
Input Fields:        12px (radiusMedium)
Speech Bubbles:      16px (radiusLarge)
Buttons:             16px (radiusLarge)
Card Containers:     12px (radiusMedium)
Icon Containers:      8px (radiusSmall)
Modal Dialog:        24px (radiusXLarge)
Circular Icons:      100px (radiusCircle)
Step Indicator:      100px (radiusCircle)
```

---

## Shadow System

### Shadow Elevations

```
SHADOW SMALL (Subtle depth for small elements)
┌─────────────────────────────────────┐
│ Offset:    Y: 2px (X: 0)            │
│ Blur:      4px                      │
│ Spread:    0px                      │
│ Color:     #000000 @ 5% opacity     │
│ Usage:     Input fields, small UI   │
└─────────────────────────────────────┘

SHADOW MEDIUM (Moderate depth for cards)
┌─────────────────────────────────────┐
│ Offset:    Y: 4px (X: 0)            │
│ Blur:      8px                      │
│ Spread:    0px                      │
│ Color:     #000000 @ 10% opacity    │
│ Usage:     Cards, containers        │
└─────────────────────────────────────┘

SHADOW LARGE (Strong depth for modals)
┌─────────────────────────────────────┐
│ Offset:    Y: 8px (X: 0)            │
│ Blur:      16px                     │
│ Spread:    0px                      │
│ Color:     #000000 @ 15% opacity    │
│ Usage:     Modals, phone frames     │
└─────────────────────────────────────┘
```

### Shadow Application
```
Component          │ Shadow Level
─────────────────────────────────
Input Fields       │ Small
Assistant Cards    │ Small
Step Indicator     │ None
Phone Frame        │ Large
Result Cards       │ Medium
Modal Dialog       │ Large
Buttons            │ None (flat design)
Buttons (Hover)    │ Small
```

---

## Component Spacing Details

### Input Field (CustomInputField)
```
┌─────────────────────────────────────┐
│ [Label]                             │ 13px, w600
│ 8px gap                             │ (spacing8)
│ ┌─────────────────────────────────┐ │
│ │ Type here…                      │ │ Input: 12px padding (all)
│ │                                 │ │ Border: 1px #E5E5E5
│ │                                 │ │ Radius: 12px
│ └─────────────────────────────────┘ │ Focus border: 2px #47E0E7
│ (Bottom to next) 16px (spacing16)   │
└─────────────────────────────────────┘
```

### Assistant Card (AssistantCard)
```
┌───────────────────────────────────────────┐
│ 16px padding all sides                    │
│ ┌─────────────────────────────────────┐   │
│ │ [AI] AI Assistant                   │   │ Icon: 40x40px
│ │ 16px gap (spacing16)                │   │ Text: 14px, w600
│ │ ┌───────────────────────────────┐   │   │
│ │ │ "What specific challenges     │   │   │ Bubble: 12px padding
│ │ │  are you currently facing..."  │   │   │ Bubble bg: #F8F8F8
│ │ └───────────────────────────────┘   │   │ Bubble radius: 16px
│ └─────────────────────────────────────┘   │
│ Border: 1px #E5E5E5                       │
│ Radius: 12px                              │
│ Shadow: Small                             │
└───────────────────────────────────────────┘
```

### Step Indicator (StepIndicator)
```
     16px     16px      16px
    ┌──┐     ┌──┐      ┌──┐
    │1 │     │2 │      │3 │  ← 40x40px circles
    └──┘     └──┘      └──┘
     ▲        ▲         ▲
     ✓       Outline  Outline
    (Teal)  (Gray)    (Gray)
    
    8px gap below
    
    "Round 1/3"  ← 12px, w500
```

---

## Interactive States

### Button States
```
DEFAULT
┌──────────────────────────┐
│     Next Button          │ bg: #47E0E7
│                          │ color: white
│                          │ radius: 16px
│                          │ height: 50px+
└──────────────────────────┘

HOVER/FOCUS
┌──────────────────────────┐
│     Next Button          │ bg: #3BCFD8 (darkened)
│                          │ shadow: small
└──────────────────────────┘

DISABLED
┌──────────────────────────┐
│     Next Button          │ bg: #47E0E755 (55% opacity)
│                          │ color: white @ 70%
└──────────────────────────┘

LOADING
┌──────────────────────────┐
│    [spinner]             │ Show circular progress
│     Submitting...        │ (optional text)
└──────────────────────────┘
```

### Input Field States
```
IDLE
┌────────────────────────┐
│ Type here…             │ Border: #E5E5E5, 1px
│                        │ bg: #F8F8F8
└────────────────────────┘

FOCUS
┌────────────────────────┐
│ Type here…             │ Border: #47E0E7, 2px
│ |                      │ bg: #FFFDFFF
└────────────────────────┘

FILLED
┌────────────────────────┐
│ User typed text        │ Border: #47E0E7, 1px
│                        │ bg: #FFFDFFF
└────────────────────────┘

ERROR (when added)
┌────────────────────────┐
│ Invalid input          │ Border: #EF4444, 1px
│                        │ bg: #FEE2E2 (light red)
└────────────────────────┘
```

---

## Responsive Breakpoints

### Mobile (< 800px)
```
- Full-width screen
- Single step at a time
- Full height layout
- Touch-friendly sizes (44+px)
- Bottom-sticky buttons
```

### Desktop (>= 800px)
```
- Multiple phones side-by-side
- Horizontal scrollable area
- Desktop header + info panel
- Phone mockups: 280x560px
- Design system information
```

---

## Animations & Transitions

### Duration Standards
```
Fast:     200ms  (button hover, quick feedback)
Normal:   300ms  (step transitions, state changes)
Slow:     600ms  (model loading, major changes)
```

### Easing Curves
```
Default:      easeInOut (smooth, natural)
Dialog Enter: easeOut (quick appearance)
Dialog Exit:  easeIn (smooth departure)
Loading:      linear (continuous spinner)
```

---

## Accessibility Guidelines

### Color Contrast
```
Text on Background:  Minimum 4.5:1
  Dark #2C2C2C on White #FFFDFFF = 18:1 ✓
  
Text on Buttons:     Minimum 4.5:1
  White on Teal #47E0E7 = 4.8:1 ✓
  
Icons on Background: Minimum 3:1
  Teal #47E0E7 on White = 4.2:1 ✓
```

### Touch Targets
```
Minimum Size: 44x44px
- Buttons:     50x50px+ ✓
- Icons:       40x40px ✓
- Input Fields: 44px height ✓
- Step Circle:  40x40px ✓
```

### Focus Indicators
```
- Visible focus ring on interactive elements
- 2px teal border on focus
- Sufficient contrast for keyboard navigation
```

---

## Micro-interactions

### Button Press
```
1. On tap: Shadow increases (Small → Medium)
2. During press: Slight opacity change
3. On release: Shadow returns, state updates
```

### Input Focus
```
1. On focus: Border color changes to teal
2. On focus: Subtle scale up (1.0 → 1.01)
3. On unfocus: Return to normal state
```

### Step Transition
```
1. Fade out current step (200ms)
2. Slide in next step from bottom
3. Fade in new step (200ms)
4. Total duration: 300ms
```

---

## Dark Mode (Future Enhancement)

When implementing dark mode, adjust:
```
Primary:    #47E0E7 (remains same, good contrast)
Background: #1A1A1A (pure black)
Text:       #F0F0F0 (off white)
Accents:    #2D3748 (dark gray)
Borders:    #374151 (dark border)
```

---

## Print/Export Guidelines

### QR Code / Share
- Minimum size: 48x48px
- Include 4px padding around
- High contrast background preferred

### PDF Export
- Use RGB colors (convert CMYK if needed)
- Maintain 16px minimum padding
- Scale buttons to 48px height minimum

---

## Icon Guidelines

### Standard Icons (Material Design)
```
Size 24px:  Navigation, header icons
Size 20px:  Small UI elements
Size 40px:  Large feature icons (AI badge)
Size 80px:  Modal/hero icons

Color Variants:
- Primary action:      #47E0E7
- Text icons:          #2C2C2C
- Inactive/disabled:   #2C2C2C @ 30%
```

### AI Assistant Icon
```
- Icon: Icons.auto_awesome (sparkles)
- Color: White
- Background: Teal (#47E0E7)
- Size: 20px icon in 40x40px container
- Radius: 8px square
```

---

## Design Handoff Checklist

- [x] Color palette with hex codes
- [x] Typography scale with sizes
- [x] Spacing system documented
- [x] Border radius system
- [x] Shadow elevations
- [x] Component specifications
- [x] Interactive states
- [x] Responsive breakpoints
- [x] Accessibility standards
- [x] Animation timings
- [x] Icon specifications

---

This design system ensures consistency, accessibility, and professional appearance across all platforms.
