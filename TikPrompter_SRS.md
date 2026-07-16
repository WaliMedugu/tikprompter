# Software Requirements Specification

## TikPrompter

**Version 0.1 (Draft)**
**Prepared for:** Wali (Product Owner / Sole Developer)
**Date:** June 12, 2026

---

## 1. Introduction

### 1.1 Purpose

This document specifies the software requirements for **TikPrompter**, a mobile teleprompter application for Android, designed primarily for TikTok content creators who need to read a script while recording video. It defines the functional and non-functional requirements that a development team (human or AI-assisted) must implement to deliver the product.

### 1.2 Document Conventions

- Requirements are uniquely identified using the prefix `FR-` (Functional Requirement) or `NFR-` (Non-Functional Requirement), followed by a category abbreviation and sequence number.
- Priority levels follow the MoSCoW method: **Must Have**, **Should Have**, **Could Have**, **Won't Have**.
- "Shall" denotes a mandatory requirement; "should" denotes a recommended requirement; "may" denotes an optional requirement.
- Each requirement is atomic (one testable statement) and free of implementation detail unless implementation detail is itself the requirement (e.g., specific Android APIs required for feasibility).

### 1.3 Intended Audience and Reading Suggestions

This document is intended for:
- The product owner, for requirements validation and prioritization
- AI-assisted or human development teams, as the primary specification for implementation
- QA personnel, for deriving test cases

Readers unfamiliar with teleprompter terminology should review the Glossary (Appendix A) before proceeding to Section 4.

### 1.4 Project Scope

TikPrompter is a **standalone Android application** providing two primary capabilities:

1. An in-app camera with video recording and an on-screen scrolling script (teleprompter), where the script text is visible to the user but excluded from the recorded video.
2. A system-wide floating overlay teleprompter that displays a draggable, resizable scrolling script window over any other application (including TikTok itself, or the device's native camera app), for users who prefer to record within TikTok or another app directly.

The product is fully offline, stores all data locally on-device, and uses no paid third-party services.

**Out of scope for this version:**
- Cloud sync, account creation, or login
- Speech-to-text word-level script tracking
- Video editing features beyond basic in-app recording
- Direct integration with, or control of, the TikTok application (no official integration exists for this use case)
- iOS support (Android only)

### 1.5 References

- IEEE 830-1998, IEEE Recommended Practice for Software Requirements Specifications
- ISO/IEC/IEEE 29148:2018, Systems and software engineering — Life cycle processes — Requirements engineering
- Android Developer Documentation: `SYSTEM_ALERT_WINDOW` permission and overlay windows (developer.android.com)

---

## 2. Overall Description

### 2.1 Product Perspective

TikPrompter is a new, independent application. It does not integrate with or depend on the TikTok app via API (no official integration exists for this use case). Its relationship to TikTok is purely contextual: it is designed for the workflows and visual conventions familiar to TikTok creators, and its floating overlay may be used **on top of** the TikTok app at the user's discretion, but TikPrompter has no awareness of, or communication with, TikTok.

### 2.2 Product Functions (High-Level Summary)

- Record video using the device's camera with a scrolling script overlay (script not baked into output video)
- Display a floating, draggable, resizable script overlay over any other app, including TikTok
- Customize script appearance: text size, color, background opacity, mirroring (horizontal/vertical)
- Control scroll speed manually (fixed rate) or automatically (pace-adaptive, in-app recording only)
- Create, edit, organize (folders, search), and import (.txt) scripts
- Operate fully offline with all data stored locally

### 2.3 User Classes and Characteristics

| User Class | Description | Technical Proficiency |
|---|---|---|
| Primary: TikTok Content Creator | Records short-form spoken-word video content and wants to read from a script without memorization, often while recording directly within TikTok | Low to Medium — expects simple, fast setup |
| Secondary: General Presenter | Uses the app for non-TikTok purposes (presentations, speeches, video calls) via the floating overlay | Low to Medium |

### 2.4 Operating Environment

- **Platform:** Android only
- **Minimum OS version:** Android 8.1 (API level 27)
- **Hardware:** Device with at least one camera, microphone, and local storage; overlay feature requires a device supporting `TYPE_APPLICATION_OVERLAY` windows
- **Connectivity:** None required; app functions fully without network access

### 2.5 Design and Implementation Constraints

- Must be built using Flutter (per product owner's standing technology constraint)
- Must use zero paid third-party services or APIs (no cloud speech recognition, no paid storage, no paid analytics)
- Must not visually replicate TikTok's branding, logo, color scheme, or UI to a degree that risks trademark infringement or app store rejection; UI should be "platform-familiar" in interaction patterns only
- Auto-scroll pace detection must rely solely on on-device audio analysis (pause/silence detection) — no speech-to-text, no cloud processing
- Floating overlay requires the Android `SYSTEM_ALERT_WINDOW` ("draw over other apps") permission, which must be granted manually by the user via system settings (cannot be requested via standard runtime permission dialog)

### 2.6 User Documentation

- An in-app first-run onboarding flow shall explain core features and guide the user through granting the overlay permission
- A help/FAQ section shall be accessible from the app's settings menu

### 2.7 Assumptions and Dependencies

- It is assumed that the user's device camera supports standard Android Camera2/CameraX APIs at the highest resolution the hardware allows, and that TikTok's own recording pipeline will downscale/resize input as needed, so TikPrompter does not need to cap its in-app recording resolution to match TikTok's limits
- It is assumed that concurrent microphone access by TikPrompter and a separate foreground recording app (e.g., TikTok or the device's native camera app) is not reliably possible on Android; auto-scroll pace detection is therefore unavailable in floating-overlay mode (see FR-SCR-004)
- It is assumed that Android's background service and overlay permission models for API 27+ remain stable enough to support persistent floating overlays without excessive OS-level termination

---

## 3. External Interface Requirements

### 3.1 User Interfaces

- The app shall provide a primary navigation structure consisting of: Home/Script Library, Camera/Recording screen, Floating Overlay launcher, and Settings
- The in-app camera screen shall display the scrolling script as an overlay on the camera preview, with all customization controls (text size, color, opacity, speed, mirroring) accessible without leaving the recording screen
- The floating overlay shall present as a resizable, draggable window with persistent mini-controls (play/pause scroll, speed adjust) visible at all times while active
- All UI text and labels shall be available in the five supported languages (Section 6.2)

### 3.2 Hardware Interfaces

- The app shall interface with the device's front and rear cameras via standard Android camera APIs
- The app shall interface with the device's microphone for auto-scroll pace detection during in-app recording
- The app shall interface with local device storage for saving scripts and recorded videos

### 3.3 Software Interfaces

- The app shall interface with the device's media gallery (e.g., MediaStore API) to save recorded videos
- The app shall interface with the Android file system to import `.txt` files as scripts
- No interfaces to the TikTok app or services are required or in scope

### 3.4 Communications Interfaces

- None. The application requires no network communication for any core function.

---

## 4. System Features (Functional Requirements)

### 4.1 Script Management

**Description:** Allows users to create, edit, import, organize, and retrieve scripts for use in the teleprompter.

**Priority:** Must Have

**Stimulus/Response Sequence:** User opens the Script Library → selects "New Script" or "Import" → enters/imports text → saves with a title → script appears in library, searchable and assignable to a folder.

| ID | Requirement | Priority |
|---|---|---|
| FR-SCRIPT-001 | The system shall allow the user to create a new script by typing or pasting text into a text input field. | Must Have |
| FR-SCRIPT-002 | The system shall allow the user to import a `.txt` file from local device storage as a new script. | Must Have |
| FR-SCRIPT-003 | The system shall require the user to assign a title to each script upon saving. | Must Have |
| FR-SCRIPT-004 | The system shall preserve paragraph breaks present in pasted or imported text as visual line breaks in the teleprompter display. | Must Have |
| FR-SCRIPT-005 | The system shall automatically wrap text to fit the display width without truncation or horizontal scrolling. | Must Have |
| FR-SCRIPT-006 | The system shall allow the user to organize scripts into user-named folders. | Must Have |
| FR-SCRIPT-007 | The system shall allow the user to search scripts by title. | Must Have |
| FR-SCRIPT-008 | The system shall allow the user to edit a previously saved script's text and title. | Must Have |
| FR-SCRIPT-009 | The system shall allow the user to delete a script, with a confirmation prompt prior to deletion. | Should Have |
| FR-SCRIPT-010 | The system shall automatically save in-progress script edits at intervals not exceeding 30 seconds, to prevent data loss in the event of a crash. | Must Have |

### 4.2 Teleprompter Display and Customization

**Description:** Core scrolling text display, shown either within the in-app camera screen or within the floating overlay, with user-configurable appearance.

**Priority:** Must Have

| ID | Requirement | Priority |
|---|---|---|
| FR-DISP-001 | The system shall display the active script as scrolling text within the recording screen and within the floating overlay. | Must Have |
| FR-DISP-002 | The system shall allow the user to adjust the displayed text size via a control accessible during script display. | Must Have |
| FR-DISP-003 | The system shall allow the user to select the displayed text color from a defined color palette. | Must Have |
| FR-DISP-004 | The system shall allow the user to adjust the background opacity of the teleprompter display, independent of text color, across a range from fully transparent to fully opaque. | Must Have |
| FR-DISP-005 | The system shall display teleprompter text using a single, fixed, bold, high-legibility font, which is not user-selectable. | Must Have |
| FR-DISP-006 | The system shall allow the user to toggle horizontal mirroring of the displayed text. | Must Have |
| FR-DISP-007 | The system shall allow the user to toggle vertical mirroring of the displayed text. | Must Have |
| FR-DISP-008 | The system shall allow the user to select either portrait or landscape orientation for the teleprompter display, independent of device rotation lock settings. | Must Have |
| FR-DISP-009 | Changes to text size, color, opacity, mirroring, or orientation shall be applied to the display within 100 milliseconds of user input. | Must Have |

### 4.3 Scroll Control

**Description:** Controls governing the rate and mode at which script text scrolls.

**Priority:** Must Have

| ID | Requirement | Priority |
|---|---|---|
| FR-SCR-001 | The system shall provide a manual scroll mode in which the user sets a fixed scroll speed via a numeric or slider control. | Must Have |
| FR-SCR-002 | The system shall provide an automatic scroll mode in which scroll speed adapts based on detected speech pauses and activity from the device microphone. | Should Have |
| FR-SCR-003 | Automatic scroll mode shall be available only when the system has active, unobstructed access to the device microphone (i.e., during in-app camera recording). | Must Have |
| FR-SCR-004 | When automatic scroll mode is selected but microphone access is unavailable (e.g., during floating overlay operation while TikTok or another application holds the microphone), the system shall fall back to manual scroll mode and display a brief, non-blocking notification informing the user of the fallback. | Must Have |
| FR-SCR-005 | The system shall allow the user to start, pause, and resume scrolling at any time via controls visible on both the recording screen and the floating overlay. | Must Have |
| FR-SCR-006 | The system shall allow the user to adjust scroll speed in real time while scrolling is active, with the change taking effect within 100 milliseconds. | Must Have |

### 4.4 In-App Camera Recording

**Description:** Built-in camera capability allowing the user to record video with the teleprompter displayed as a visual aid (not included in the output video).

**Priority:** Must Have

| ID | Requirement | Priority |
|---|---|---|
| FR-CAM-001 | The system shall provide an in-app camera preview using the device's front or rear camera, selectable by the user. | Must Have |
| FR-CAM-002 | The system shall record video at the highest resolution supported by the selected camera hardware by default. | Must Have |
| FR-CAM-003 | The system shall allow the user to select a recording frame rate of either 30 fps or 60 fps prior to recording. | Must Have |
| FR-CAM-004 | The system shall allow the user to start, pause, resume, and stop video recording. | Must Have |
| FR-CAM-005 | The system shall not include the teleprompter text, background, or any overlay UI elements in the recorded video output. | Must Have |
| FR-CAM-006 | The system shall save completed recordings to the device's media gallery, accessible via the app's own gallery view. | Must Have |
| FR-CAM-007 | The system shall impose no maximum duration limit on in-app recordings beyond limits imposed by available device storage. | Must Have |
| FR-CAM-008 | In the event of an application crash during active recording, the system shall preserve the video footage captured up to the point of the crash as a saved file in the device's media gallery. | Must Have |

### 4.5 Floating Overlay Mode

**Description:** A system-wide overlay window displaying the teleprompter over any other application, including TikTok.

**Priority:** Must Have

| ID | Requirement | Priority |
|---|---|---|
| FR-OVL-001 | The system shall, upon user request, display the teleprompter as a floating window positioned above all other applications, including the device home screen, TikTok, and other running apps. | Must Have |
| FR-OVL-002 | The floating overlay shall be repositionable by the user via drag gesture. | Must Have |
| FR-OVL-003 | The floating overlay shall be resizable by the user via drag gestures on its corners or edges. | Must Have |
| FR-OVL-004 | The floating overlay's maximum size shall be constrained to less than the full width and height of the device display. | Must Have |
| FR-OVL-005 | The floating overlay shall display persistent, always-visible mini-controls for play/pause and scroll speed adjustment. | Must Have |
| FR-OVL-006 | The system shall request the `SYSTEM_ALERT_WINDOW` ("draw over other apps") permission via guided onboarding, directing the user to the relevant system settings screen if the permission is not already granted. | Must Have |
| FR-OVL-007 | The system shall display a persistent notification or status indicator while the floating overlay is active, in compliance with Android background service requirements. | Must Have |
| FR-OVL-008 | The user shall be able to close the floating overlay at any time via a dedicated control on the overlay itself. | Must Have |

---

## 5. Non-Functional Requirements

### 5.1 Performance Requirements

| ID | Requirement | Priority |
|---|---|---|
| NFR-PERF-001 | The application shall complete cold start (from launch to interactive Home screen) in no more than 2 seconds on a device meeting the minimum supported OS version. | Must Have |
| NFR-PERF-002 | The teleprompter scroll animation shall render at a minimum of 30 frames per second during active scrolling, regardless of scroll speed setting. | Must Have |
| NFR-PERF-003 | User interactions with display customization controls (text size, color, opacity, mirroring) shall be reflected on screen within 100 milliseconds. | Must Have |
| NFR-PERF-004 | Floating overlay drag and resize operations shall track the user's touch input with no perceptible lag (target: under 100 milliseconds latency). | Must Have |

### 5.2 Safety Requirements

| ID | Requirement | Priority |
|---|---|---|
| NFR-SAFE-001 | The system shall not perform any action that interferes with, modifies, or injects content into another application's user interface (including TikTok) beyond displaying TikPrompter's own overlay window on top of it. | Must Have |

### 5.3 Security Requirements

| ID | Requirement | Priority |
|---|---|---|
| NFR-SEC-001 | The system shall store all user data (scripts, settings, recordings) exclusively on local device storage, with no transmission to any external server. | Must Have |
| NFR-SEC-002 | The system shall request only the Android permissions strictly necessary for its functionality (camera, microphone, storage, overlay) and shall not request unrelated permissions. | Must Have |

### 5.4 Software Quality Attributes

| ID | Requirement | Priority |
|---|---|---|
| NFR-QUAL-001 | The application shall not require an internet connection for any feature to function. | Must Have |
| NFR-QUAL-002 | In the event of an unexpected application crash, unsaved script edits made within the prior 30 seconds may be lost, but no previously saved scripts, settings, or completed recordings shall be corrupted or lost. | Must Have |
| NFR-QUAL-003 | The application's user interface shall not visually replicate TikTok's logo, brand colors, or distinctive UI elements to a degree likely to cause user confusion or violate platform store policies regarding intellectual property. | Must Have |

### 5.5 Compliance Requirements

| ID | Requirement | Priority |
|---|---|---|
| NFR-COMP-001 | The application shall comply with Google Play Store policies regarding apps that use the `SYSTEM_ALERT_WINDOW` permission, including providing a clear in-app explanation of why the permission is requested. | Must Have |

---

## 6. Other Requirements

### 6.1 Data Requirements

- Scripts shall be stored in a local, structured format (e.g., local database) supporting title, body text, folder assignment, and timestamps for creation/modification
- Recorded videos shall be stored as standard video files in the device's shared media storage, accessible by other apps (e.g., gallery apps, file managers, and TikTok's own upload picker)

### 6.2 Internationalization

| ID | Requirement | Priority |
|---|---|---|
| NFR-I18N-001 | The application's user interface shall be available in the following languages at launch: English, Spanish, Portuguese, Hindi, and French. | Must Have |
| NFR-I18N-002 | The user shall be able to select their preferred UI language from within the application's settings, independent of the device's system language. | Should Have |

---

## Appendix A: Glossary

| Term | Definition |
|---|---|
| Teleprompter | A display showing scrolling script text to assist a presenter in reading aloud while appearing to speak naturally |
| Floating Overlay | A window displayed on top of all other applications, repositionable and resizable by the user |
| Auto-Scroll (Pace-Adaptive) | A scroll mode in which the scroll rate adjusts automatically based on detection of speech pauses via the device microphone |
| Mirroring | Flipping the displayed text horizontally and/or vertically, typically for use with physical beam-splitter teleprompter rigs |
| In-App Camera | The application's built-in camera recording feature, as distinct from the device's native camera app or TikTok's recording screen |

---

## Appendix B: Analysis Models

### B.1 High-Level Use Case Summary

- **UC-1: Record with In-App Camera** — User selects a script, opens the camera screen, configures display settings, starts recording, reads from the scrolling teleprompter, stops recording, and the video is saved to the gallery (available for later upload to TikTok) without the teleprompter visible in the output.
- **UC-2: Use Floating Overlay Over TikTok** — User selects a script, activates the floating overlay, grants overlay permission if not already granted, opens TikTok, positions the overlay over TikTok's recording screen, and reads from the teleprompter while recording natively within TikTok.
- **UC-3: Manage Script Library** — User creates, imports, edits, organizes into folders, searches, and deletes scripts.

### B.2 Data Flow Summary

- Script text (typed, pasted, or imported) → local storage (script library)
- Local storage → teleprompter display engine (rendering, scrolling)
- Microphone input (in-app recording only) → pace detection module → scroll speed adjustment
- Camera input → recording engine → device media gallery (output, excludes teleprompter overlay)

---

## Appendix C: Issues List (Open Questions / TBDs)

| ID | Issue | Status |
|---|---|---|
| ISS-001 | Final visual design must be reviewed to ensure sufficient differentiation from TikTok's branding/UI to avoid trademark and app store policy issues. This is a design task, not a functional requirement, but must be resolved before release. | Open |
| ISS-002 | Auto-scroll pace detection (FR-SCR-002) is unavailable during floating overlay mode (including over TikTok) due to Android microphone access restrictions when another foreground app is recording. This is an accepted constraint (Option A), not a defect, and should be clearly communicated to users in onboarding. | Resolved (Accepted Constraint) |
| ISS-003 | Specific color palette options for FR-DISP-003 have not yet been defined. | Open |
| ISS-004 | Exact onboarding flow copy/steps for overlay permission (FR-OVL-006) to be designed. | Open |
