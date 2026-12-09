HABITTODAY
==========

A small habit tracker for iPhone, built in SwiftUI as part of my individual challenge at the Apple Developer Academy.

HabitToday is not only an app. It is the final step of a design experiment: can AI be a reliable design partner, and what does it take for its designs to follow Apple's Human Interface Guidelines?

WHAT YOU'LL FIND HERE
---------------------

- The challenge and the questions behind the experiment, with the scores of all 12 tests
- Why I built the app natively
- What the app does
- The design decisions, linked to the HIG
- Requirements, how to run the app, quality checks and roadmap

THE CHALLENGE
-------------

"Design an AI co-created digital artifact that follows Apple's Human Interface Guidelines, comparing different prompts aimed at the same result and documenting how AI shaped the quality and UX of the project."

During the challenge I gave AI the same goal, the "Today" screen of a habit tracker, using four different prompts:

Prompt              Approach
------------------  --------------------------------------------------------------------
A · Minimal         Only "design the home screen of an iPhone habit tracker app"
B · Functional      Describes the content of the screen
C · HIG-explicit    Names the HIG components to use
D · HIG + identity  Same as C, plus tone of voice, one tint color and rounded typography

I generated 12 screens in total (a pilot plus two runs per prompt in fresh sessions) and scored each one against a ten-point HIG checklist.

Prompt              Pilot  Run 1  Run 2
------------------  -----  -----  -----
A · Minimal         3.0    4.0    4.0
B · Functional      6.0    5.5    5.0
C · HIG-explicit    9.0    9.0    9.0
D · HIG + identity  9.5    9.5    9.5

Prompt D gave the best result, so this app is the native version of that design.

WHY BUILD IT NATIVELY
---------------------

The mockups looked right, but looking right is not the same as being right. Inspecting them revealed problems no screenshot could show:

- Every mockup drew a fake iOS status bar. On a real device the system draws it.
- Most controls were not real buttons, so VoiceOver could not recognize them.
- Dark Mode and Dynamic Type only worked when explicitly requested.

Building the screen in SwiftUI with Apple's own components was the real test of whether the design holds up.

WHAT THE APP DOES
-----------------

- Today: a summary of the day's progress with a short, encouraging message, and habits grouped into Morning and Evening.
- Mark a habit as done with a single tap; the row shows the time it was completed.
- Add a habit from the button in the navigation bar, choosing its name, goal, time of day and icon.
- Delete a habit by swiping left.
- Stats and Settings tabs are placeholders for now.

DESIGN DECISIONS
----------------

Element             HIG guidance                               How it is implemented
------------------  -----------------------------------------  ----------------------------------------------------------
Navigation          Large titles help people stay oriented     navigationTitle in a NavigationStack
Top-level sections  A tab bar for the main areas of the app    TabView with Today, Stats and Settings
Primary action      Actions belong in the navigation bar       + button as a .primaryAction toolbar item
Content             Grouped lists are easy to scan             List with the .insetGrouped style
Icons               Use SF Symbols                             SF Symbols throughout
Type                Use text styles to support Dynamic Type    System text styles and @ScaledMetric sizes
Color               Use semantic colors and support Dark Mode  System colors plus one accent with light and dark variants
Accessibility       Controls must be usable with VoiceOver     Each habit row is a Button with a label, value and hint
Touch targets       At least 44 × 44 pt                        Minimum row height and icon buttons of 44 pt

REQUIREMENTS
------------

- Xcode 27 or later
- iOS 18.0 or later
- iPhone only (designed for iPhone 16)

GETTING STARTED
---------------

1. Clone the repository and open HabitToday.xcodeproj.
2. Select an iPhone 16 simulator or a connected iPhone 16 as the run destination.
3. Press ⌘R to build and run.

Habits are kept in memory in this first version, so the app starts with four sample habits each time it launches.

QUALITY CHECKS
--------------

Before each release I check the app against the same HIG checklist used in the experiment, plus three device tests:

- Dark Mode: every screen in both appearances.
- Dynamic Type: the largest accessibility text size, with no clipped text.
- VoiceOver: each habit is read as one button with its state ("Done" or "Not done"), checked with Accessibility Inspector.

PROJECT STRUCTURE
-----------------

HabitToday/
├── HabitTodayApp.swift          App entry point
├── ContentView.swift            Tab bar
├── Models/
│   ├── Habit.swift              Habit and time-of-day model
│   └── HabitStore.swift         In-memory store
└── Views/
    ├── TodayView.swift          Today screen
    ├── ProgressSummaryCard.swift
    ├── HabitRow.swift
    ├── AddHabitView.swift
    └── PlaceholderViews.swift   Stats and Settings

HOW AI WAS USED
---------------

Documenting the role of AI is part of the challenge. The design exploration, the scoring and parts of the code were developed with AI assistance, and every output was reviewed against the HIG checklist. The details, including what was corrected by hand, are in AI_LOG.txt.

ROADMAP
-------

- Save habits between launches with SwiftData
- Weekly progress in the Stats tab
- Daily reminders in Settings
- Add status-bar and accessible-control checks to the HIG checklist
