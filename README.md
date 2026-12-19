<div align="center">

# MELDORA

### **Together, ideas become action.**

*A real-time enterprise collaboration platform powered by the **Collective Action Engine** — transforming shared ideas into accountable decisions and measurable execution.*

[![Flutter](https://img.shields.io/badge/Flutter-3.50.3-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.14.3-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Serverpod](https://img.shields.io/badge/Serverpod-4.2.0-101B35?style=for-the-badge&logo=dart&logoColor=22D3EE)](https://serverpod.dev)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16.13-356DFF?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.postgresql.org)
[![Hackathon](https://img.shields.io/badge/YUGMORA-CMRTC%20%7C%20Enterprise%20Tech-8B5CF6?style=for-the-badge)](https://github.com/srithaja23/Meldora)

<p align="center">
  <a href="#-the-problem--solution">Overview</a> •
  <a href="#-collective-action-engine">Action Engine</a> •
  <a href="#-key-features">Features</a> •
  <a href="#-architecture">Architecture</a> •
  <a href="#-quick-start">Quick Start</a> •
  <a href="#-api--database-explorer">API & DB</a> •
  <a href="#-demo-walkthrough">Demo Script</a>
</p>

</div>

---

## ⚡ The Problem & Solution

Traditional enterprise tools scatter collaboration across separate apps — messages live in chat, debates disappear in meetings, and tasks sit disconnected in trackers.

**MELDORA** unifies the entire journey inside **one shared digital room**:

```text
CONNECT  ──▶  COLLABORATE  ──▶  CONTRIBUTE  ──▶  DECIDE  ──▶  EXECUTE  ──▶  MEASURE
```

> **One shared space. Multiple participants. One collective intelligence. Better decisions. Measurable action.**

Built for **YUGMORA Hackathon @ CMR Technical Campus (CMRTC)** under the **Enterprise Technology** track, MELDORA serves enterprises, corporate teams, universities, innovation workshops, campus events, and project teams.

---

## 🚀 Collective Action Engine

MELDORA's signature innovation closes the gap between **discussion** and **accountable delivery**:

```mermaid
flowchart LR
    A["1. Challenge\nHost defines problem,\npriority & deadline"] --> B["2. Ideas\nTeam contributes &\nendorses proposals"]
    B --> C["3. Collaborate\nDiscussion, comments\n& announcements"]
    C --> D["4. Live Voting\nSingle/Multi-choice\nAnon or Identified"]
    D --> E["5. Decision\nApprove, Reject or\nRequest Revision"]
    E --> F["6. Action Tasks\nAssign owner, priority\n& track progress"]
    F --> G["7. Outcome & Audit\nLive completion metrics\n& immutable log"]
```

| Stage | What Happens | Authoritative Guarantee |
| :--- | :--- | :--- |
| **1. Challenge** | Host introduces a business problem with priority and optional deadline. | Host/Manager RBAC enforced server-side. |
| **2. Collective Ideas** | Participants propose solutions and endorse ideas with one-tap support. | Unique `(ideaId, userId)` constraint prevents duplicate endorsements. |
| **3. Collaboration** | Real-time room discussion and host-only broadcast announcements. | Persisted in PostgreSQL and pushed via Serverpod WebSocket streams. |
| **4. Live Voting** | Single-choice or multiple-choice polls, anonymous or identified. | Transactional server validation ensures one valid ballot per participant. |
| **5. Decision** | Host/Manager approves, rejects, or requests revision with rationale. | Records `totalVotesSnapshot` at decision time and notifies participants. |
| **6. Action Tasks** | Decisions convert into assigned tasks (`pending`, `inProgress`, `blocked`, `completed`). | Auto-updates progress (`100%` on completion) and triggers assignee alerts. |
| **7. Outcome & Audit** | Live decision-to-action summary + immutable governance trail. | Calculated directly from PostgreSQL — zero hardcoded metrics. |

---

## ✨ Key Features

- **🏢 Multi-Tenant Organizations** — Create organizations, manage departments, generate unique invite codes (`INV-XXXXXX`), accept invitations, and enforce strict organization isolation across 5 roles (`Administrator`, `Manager`, `Team Lead`, `Employee`, `Guest`).
- **🔐 Built-in Authentication** — Powered by Serverpod 4.2.0 email IDP & JWT refresh tokens (`serverpod_auth_idp`), with automatic `MeldoraProfile` provisioning, session persistence, and protected GoRouter navigation.
- **🚪 Shared Collaboration Rooms** — Create rooms with category filters (`Team Collaboration`, `Decision Room`, `Innovation Workshop`, `Enterprise Meeting`, `Campus Event`, `Project Room`), capacity limits, visibility rules, unique join codes (`MLD-XXXXXX`), and shareable **QR codes** (`meldora://room/<code>`).
- **📡 Real-Time Synchronization** — Backed by Serverpod's WebSocket stream (`client.room.watchRoom(roomId)`) and `session.messages` pub/sub channels — with automatic reconnection and zero fake polling.
- **⏱️ Collective Moment** — Host-triggered synchronized countdowns, reveals, live challenges, collective votes, and milestones displayed live across connected room participants.
- **📋 Task Execution Board** — Track room and personal tasks with status filtering, priority badges, progress bars, reassignments, and task comments.
- **📊 Real-Time Insights & Audit** — Live PostgreSQL-computed KPIs (active rooms, participation rate, ideas, approved decisions, completion percentage, blocked/overdue tasks) paired with an immutable `audit_log`.
- **🔔 In-App Notifications** — Alerts for voting opened/closed, approved decisions, task assignments, and reassignments with read/unread tracking and unread badge counts.
- **🤖 Optional AI Intelligence Hook** — `summarizeRoomWithAi` checks server-side credentials securely without exposing keys in Flutter, degrading gracefully when AI keys are not configured.
- **🎨 Enterprise Material 3 Design System** — Custom connected-nodes `MeldoraLogo`, responsive `NavigationRail` (desktop/tablet) and `NavigationBar` (mobile), plus consistent tokens via Riverpod and GoRouter.

<details>
<summary><b>🎨 Brand Palette & Visual System (click to expand)</b></summary>
<br>

| Token | Hex | Usage |
| :--- | :---: | :--- |
| **Deep Navy** | `#101B35` | Sidebar shell, hero surfaces, primary contrast |
| **Electric Blue** | `#356DFF` | Primary actions, active indicators, accents |
| **Violet** | `#8B5CF6` | Collective Action gradients, role & idea badges |
| **Cyan** | `#22D3EE` | Live states, active rail icons, highlights |
| **Background** | `#F6F8FC` | Clean enterprise canvas |
| **Surface** | `#FFFFFF` | Cards, dialogs, inputs |
| **Primary Text** | `#172033` | High-contrast readable typography |

Typography: **Plus Jakarta Sans** (headings) + **Inter** (body) via `google_fonts`.

</details>

---

## 🏗️ Architecture

```mermaid
flowchart TB
    subgraph Client ["Flutter Client (meldora_flutter)"]
        UI["Material 3 Screens\n(Dashboard • Rooms • Workspace\nTasks • Org • Insights • Profile)"]
        State["Riverpod Providers\n& Protected GoRouter"]
        GenClient["Generated Serverpod Client\n(meldora_client)"]
        UI --> State --> GenClient
    end

    subgraph Server ["Serverpod 4.2.0 Backend (meldora_server)"]
        API["RPC API (:8085)\n6 Domain Endpoints + Auth"]
        WS["WebSocket Stream\nwatchRoom(roomId)"]
        Web["Web & Config Route (:8082)\n/assets/assets/config.json"]
        Insights["Insights (:8081)"]
        Helpers["RBAC • Audit • Events\nNotifications • Analytics"]
        API --> Helpers
        WS --> Helpers
    end

    subgraph Data ["Persistence"]
        PG[("PostgreSQL 16.13\n55 Public Tables\n(20 MELDORA + 35 Core/Auth)")]
    end

    GenClient <-->|"Type-Safe RPC"| API
    GenClient <-->|"Live Events"| WS
    Helpers <-->|"Serverpod ORM\n& Transactions"| PG
```

---

## 🗂️ Interactive Project Structure

<details>
<summary><b>Browse workspace folders (click to expand)</b></summary>

```text
Meldora/
├── pubspec.yaml                       # Dart workspace root
├── AGENTS.md                          # Serverpod App Studio & agent workflow guide
├── meldora_server/                    # Dart / Serverpod 4.2.0 backend
│   ├── config/
│   │   ├── development.yaml           # API :8085 | Insights :8081 | Web :8082 | Embedded PG
│   │   └── generator.yaml             # Codegen paths
│   ├── lib/
│   │   ├── server.dart                # Auth, Cloud Storage fallback, AppConfigRoute
│   │   └── src/
│   │       ├── auth/                  # EmailIdpEndpoint & JwtRefreshEndpoint
│   │       ├── endpoints/             # Profile, Organization, Room, Collaboration, Task, Analytics
│   │       ├── greetings/             # Connectivity verification endpoint
│   │       ├── models/                # 41 .spy.yaml definitions (20 tables, 12 enums, DTOs, exception)
│   │       └── services/              # meldora_helpers.dart (RBAC, audit, events, analytics)
│   ├── migrations/                    # Initial Serverpod + MELDORA additive schema migrations
│   └── test/integration/              # Greeting & full Collective Action Engine workflow tests
├── meldora_client/                    # Auto-generated type-safe RPC client (do not hand-edit)
└── meldora_flutter/                   # Flutter 3.50.3 multi-platform app
    ├── assets/config.json             # Default API URL: http://localhost:8085
    ├── lib/
    │   ├── client.dart                # Client init + FlutterAuthSessionManager
    │   ├── main.dart                  # ProviderScope + MeldoraApp
    │   ├── providers/                 # Riverpod providers & watchRoom WebSocket stream
    │   ├── router/                    # GoRouter with auth-protected ShellRoute
    │   ├── theme/                     # MeldoraColors & MeldoraTheme
    │   ├── widgets/                   # MeldoraLogo, AppShell, Cards, Badges, KPI tiles
    │   └── screens/                   # Welcome/Auth, Dashboard, Org, Rooms, Workspace, Tasks, Analytics, Notifications, Profile
    └── test/                          # Widget & formatter tests
```

</details>

---

## 🔍 API & Database Explorer

<details>
<summary><b>📡 Serverpod Endpoints (click to expand)</b></summary>
<br>

All domain endpoints enforce `requireLogin => true` and verify organization/room membership server-side.

| Endpoint | Methods |
| :--- | :--- |
| **`profile`** | `getMyProfile`, `updateProfile`, `getDashboardSummary` |
| **`organization`** | `createOrganization`, `listMyOrganizations`, `getOrganizationOverview`, `createDepartment`, `createInvitation`, `acceptInvitation`, `updateMemberRole` |
| **`room`** | `createRoom`, `listRooms`, `joinRoom`, `leaveRoom`, `getRoomSnapshot`, `updateRoomStatus`, `updateRoomSettings`, `watchRoom` *(stream)* |
| **`collaboration`** | `createChallenge`, `submitIdea`, `toggleIdeaSupport`, `postMessage`, `createVotingSession`, `castVote`, `closeVotingSession`, `recordDecision`, `getOutcomeSummary`, `triggerCollectiveMoment`, `clearCollectiveMoment` |
| **`task`** | `createTask`, `listMyTasks`, `listRoomTasks`, `listOrganizationTasks`, `updateTaskStatus`, `assignTask`, `addTaskComment`, `listTaskComments` |
| **`analytics`** | `getAnalyticsSummary`, `listNotifications`, `markNotificationRead`, `markAllNotificationsRead`, `listAuditLogs`, `summarizeRoomWithAi` |
| **`greeting`** | `hello(name)` *(connectivity check)* |
| **`emailIdp` / `jwtRefresh`** | Built-in Serverpod email/OTP sign-in, registration, password reset, and JWT token refresh |

</details>

<details>
<summary><b>🗄️ PostgreSQL Schema — 20 MELDORA Tables (click to expand)</b></summary>
<br>

| Domain | Tables |
| :--- | :--- |
| **Identity & Org** | `meldora_profile`, `organization`, `department`, `organization_member`, `organization_invitation` |
| **Rooms** | `room`, `room_participant`, `room_activity` |
| **Collective Action Engine** | `challenge`, `idea`, `idea_support`, `discussion_message`, `voting_session`, `voting_option`, `vote`, `decision` |
| **Execution & Governance** | `action_task`, `task_comment`, `notification_item`, `audit_log` |

> Initialized with **55 total public tables** (20 MELDORA + 35 Serverpod core/auth tables), **36 foreign keys**, and **48 indexes** on MELDORA tables.

</details>

---

## 🛠️ Quick Start

### Prerequisites
- **Flutter** `3.44.4+` *(verified on `3.50.3`)*
- **Dart** `3.12.2+` *(verified on `3.14.3`)*
- **Serverpod CLI** `4.2.0`
- **No external PostgreSQL or Docker required** for local dev — Serverpod runs embedded PostgreSQL `16.13` automatically.

### 1. Clone & Install Dependencies
```bash
git clone https://github.com/srithaja23/Meldora.git
cd Meldora
dart pub get
```

### 2. Configure Local Secrets
Create `meldora_server/config/passwords.yaml` (git-ignored) with your local `development` and `test` database, service secret, email pepper, and JWT keys.

### 3. Start the Serverpod Backend
Start with **Serverpod App Studio** (recommended) or from the server directory:
```bash
cd meldora_server
serverpod start
```
Default development ports:
| Service | URL |
| :--- | :--- |
| **API Server** | `http://localhost:8085` |
| **Web Server & Config** | `http://localhost:8082` |
| **Insights** | `http://localhost:8081` |

> **Why port `8085`?** Port `8085` is pre-configured in `meldora_server/config/development.yaml` and `meldora_flutter/assets/config.json` to coexist cleanly with services occupying port `8080` (such as Jenkins).

### 4. Run the Flutter App
```bash
cd meldora_flutter
flutter run -d chrome
```
*(For Android emulators, pass `--dart-define=SERVER_URL=http://10.0.2.2:8085`; for physical devices, use your machine's LAN IP.)*

> **Dev Auth Tip:** When running in `development` mode, email verification codes are printed directly in the Serverpod server console.

### 5. Run Analysis & Tests
```bash
# Backend integration tests (runs against embedded PostgreSQL)
cd meldora_server
dart analyze
dart test --reporter expanded

# Flutter static analysis & widget tests
cd ../meldora_flutter
flutter analyze
flutter test
```

<details>
<summary><b>🎬 5-Minute Live Demo Script (click to expand)</b></summary>
<br>

1. **Manager (Browser A):** Sign in → create an organization (e.g., *Yugmora Enterprise*) → add a department → invite two teammates → click **Create Room** → share the generated `MLD-XXXXXX` code / **QR code**.
2. **Employee 1 & 2 (Browser B & C):** Sign in → accept invite code → click **Join Room** → enter `MLD-XXXXXX` → watch participants update live across all windows.
3. **Collective Action Flow:**
   - **Challenge:** Manager introduces *"Reduce onboarding time by 50%"*.
   - **Ideas:** Employees submit proposals and endorse each other's ideas.
   - **Collective Moment:** Manager triggers a 30-second synchronized vote countdown banner.
   - **Live Vote:** Manager opens a poll from ideas → participants cast validated votes → manager closes voting.
   - **Decision:** Manager approves the winning proposal (vote count snapshot recorded).
   - **Execution:** Manager creates assigned tasks → employees update statuses to **In Progress** and **Completed**.
   - **Measure:** Open **Overview** (Outcome Summary) and **Insights & Audit** to show real PostgreSQL-computed completion metrics and immutable audit history.

</details>

<details>
<summary><b>🧰 Troubleshooting & Notes (click to expand)</b></summary>
<br>

- **Regenerating client code:** After modifying `.spy.yaml` models or endpoints, run `serverpod generate` inside `meldora_server/` (never edit files in `meldora_client/lib/src/protocol/` manually).
- **Database migrations:** Run `serverpod create-migration --tag <lowercase-dash-tag>` inside `meldora_server/` after adding or changing `table:` models.
- **Camera QR scanning:** QR generation (`qr_flutter`) works across all platforms; pasting a room code or `meldora://room/MLD-XXXXXX` URI works on web/desktop. Native camera scanning can be added via `mobile_scanner` when targeting Android/iOS.
- **Slow embedded PostgreSQL first download:** On slow networks, Serverpod's initial download of `serverpod-postgres-16.13.0-r2-windows-x64.tar.xz` may time out. You can verify connectivity to GitHub Releases or pre-populate `%LOCALAPPDATA%\serverpod\Cache\pg-binaries\16.13.0-r2\windows-x64`.

</details>

---

## ✅ Verified Status

| Check | Result |
| :--- | :--- |
| `dart test` (`meldora_server`) | **3 / 3 passing** — greeting + full org/room/ideas/voting/decision/task/analytics workflow |
| `flutter test` (`meldora_flutter`) | **3 / 3 passing** — brand logo, KPI tile, enum formatters |
| `flutter analyze` | **0 errors, 0 warnings** (1 deprecation info lint in `test/widget_test.dart`) |
| `dart analyze` (`meldora_server`) | **0 issues** |
| Database schema | Migration `20261219125510025-meldora-initial-schema` applied cleanly (**55** public tables) |

---

<div align="center">

**MELDORA** — *Together, ideas become action.*

Built with Flutter, Dart, Serverpod 4.2.0 & PostgreSQL for **YUGMORA @ CMRTC**.

</div>