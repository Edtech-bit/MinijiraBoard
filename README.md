# MiniJira Board

## Midterm Lab Activity 3 – Group Project

## Group 7

### Group Members and Roles

**PINEDA, Eldrin Josh** – Group Leader and Overall Coordination  
Led the group, coordinated task assignments, checked requirements, tested features, and helped finalize the documentation.

**LOZANO, Aaron Daniel** – Core Logic and App Structure  
Worked on the main app structure, task list management, CRUD functionality, and navigation between screens.

**PRADILLA, Khristian Carl** – UI Layout and Design  
Focused on the task board layout, card design, sprint summary containers, and overall UI spacing and alignment.

**ANUNCIATION, Adrian** – Task Form and Validation  
Implemented the add and edit task form, dropdown selections, and description character counter with color changes.

**CASTILLO, Ed Clarence** – Reusable Widgets and UI Components  
Created reusable widgets such as task cards, stat boxes, and priority labels to avoid repeated UI code.

All members contributed through planning, coding, debugging, and group discussions.

---

## How to Run the App

Make sure Flutter is properly installed on your system.  
The app can be run on a web browser, emulator, or physical device.

Install required dependencies:

- flutter pub get
- flutter run

---

## App Features

- Create new tasks  
- Edit existing tasks  
- Delete tasks  
- Display tasks in a scrollable list using cards  
- Live sprint summary that updates automatically  
- Description character counter with color-based feedback  
- Quick filters for task viewing  
- Reusable widget components  
- Starts with at least six sample tasks  

---

## Task Fields

Each task includes the following required fields:
- Title  
- Description  
- Priority (Low, Medium, High)  
- Status (To Do, In Progress, Done)  

---

## Screen A – Task Board

### Sprint Summary Row

At the top of the screen, three containers display the number of tasks under:
- To Do  
- In Progress  
- Done  

These values update automatically whenever tasks are added, edited, or deleted.

---

### Summary Card

A summary card displays:
- Total number of tasks  
- Number of completed tasks  
- Number of remaining tasks  

This section updates live based on the current task list.

---

### Quick Filters

The task board includes filter buttons for:
- All tasks  
- High Priority tasks  
- Done tasks  

The filters continue to work correctly even after task updates or deletions.

---

### Task List

Tasks are displayed in a scrollable list using card-style layout.  
Each task card shows:
- Task title  
- Priority label  
- Status label  
- Short description preview  
- Edit and Delete buttons  

---

### Add Task Button

A floating action button is used to open the task form for adding a new task.

---

## Screen B – Task Form (Add / Edit)

### Inputs
- Title field  
- Description field (multi-line)  
- Priority dropdown  
- Status dropdown  

---

### Description Character Counter

While typing the description, the app shows the number of characters used along with a status label.

Character rules:
- 0–40 characters: Safe  
- 41–80 characters: Warning  
- 81–120 characters: Danger  
- Over 120 characters: Saving is disabled  

The text color changes based on the current character range.

---

### Buttons
- Save or Update: Adds a new task or updates an existing one  
- Cancel: Returns to the task board without saving changes  

---

## Reusable Widgets

To reduce repeated code, the app uses reusable widgets, including:
- StatBox widget for sprint summary containers  
- TaskCard widget for displaying task details  
- Priority badge widget for priority labels  

---



