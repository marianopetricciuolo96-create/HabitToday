HABITTODAY
==========

A small habit tracker for iPhone, built in SwiftUI by a designer who wanted to put AI to the test.

HabitToday is not only an app. It is the final step of a design experiment: can AI be a reliable design partner, and what does it take for its designs to follow Apple's Human Interface Guidelines?

The full story is on Medium: [article link]

WHAT YOU'LL FIND HERE
---------------------

- The experiment and the question behind it, with the scores of all 12 tests
- Why I built the app natively
- What the app does
- The design decisions, linked to the HIG
- Requirements, how to run the app, quality checks and roadmap

THE EXPERIMENT
--------------

Every week a new tool promises to design screens in seconds. I wanted to test one properly and judge its work the way I judge my own: against Apple's Human Interface Guidelines, with no shortcuts.

I gave AI the same goal, the "Today" screen of a habit tracker, using four different prompts:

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
- Mark a habit as done with a single tap; the row shows the time it was completed. Today starts fresh every day.
- Add a habit from the button in the navigation bar, choosing its name, goal, time of day, icon and color.
- Delete a habit by swiping left.
- Stats: a chart of the last seven days and, for each habit, on how many of those days it was completed.
- Settings: an optional daily reminder at a time of your choice, and a way to reset to the sample habits.
- Saved on the device: habits and their history are kept between launches.

DESIGN DECISIONS
----------------

Element             HIG guidance                                  How it is implemented
------------------  --------------------------------------------  -----------------------------------------------------------
Navigation          Large titles help people stay oriented        navigationTitle in a NavigationStack
Top-level sections  A tab bar for the main areas of the app       TabView with Today, Stats and Settings
Primary action      Actions belong in the navigation bar          + button as a .primaryAction toolbar item
Content             Grouped lists are easy to scan                List with the .insetGrouped style
Icons               Use SF Symbols                                SF Symbols throughout
Type                Use text styles to support Dynamic Type       System text styles and @ScaledMetric sizes
Color               Use semantic colors and support Dark Mode     System colors plus one accent with light and dark variants
Accessibility       Controls must be usable with VoiceOver        Each habit row is a Button with a label, value and hint
Touch targets       At least 44 × 44 pt                           Minimum row height and icon buttons of 44 pt
Charts              Keep charts simple and accessible             Swift Charts bar chart, plus a text summary for each habit
Notifications       Ask for permission in context, not at launch  Permission is requested only when the reminder is turned on
Empty states        Explain what to do when there is no content   ContentUnavailableView with an Add Habit button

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

On first launch the app shows four sample habits with a few days of history, so the Stats tab has something to show. You can replace them from Settings.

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
│   ├── Habit.swift              Habit, time of day and color
│   └── HabitStore.swift         Habits, stats and saving to the device
├── Services/
│   └── ReminderScheduler.swift  Daily local notification
└── Views/
    ├── TodayView.swift          Today screen
    ├── ProgressSummaryCard.swift
    ├── HabitRow.swift
    ├── HabitIcon.swift
    ├── AddHabitView.swift
    ├── StatsView.swift          Weekly chart and progress per habit
    └── SettingsView.swift       Reminder, reset and about

HOW AI WAS USED
---------------

Since the whole project is about AI, I documented its role. The design exploration, the scoring and parts of the code were developed with AI assistance, and every output was reviewed against the HIG checklist. The details, including what was corrected by hand, are in AI_LOG.txt.

ROADMAP
-------

Done in this version:

- Save habits between launches
- Weekly progress in the Stats tab
- Daily reminder in Settings

Next:

- Edit an existing habit
- A Home Screen widget for today's progress
- Sync across devices with iCloud
- Add status-bar and accessible-control checks to the HIG checklist
