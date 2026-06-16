# QuantYou

QuantYou is a personal behavioral intelligence platform.

The goal is not to track data.

The goal is to transform everyday conversations into structured behavioral intelligence that can be analyzed, summarized, and eventually used for prediction and intervention.

---

## Vision

Most people collect data:

* Sleep data
* Nutrition data
* Workout data
* Study data
* Productivity data

Very few people understand the behavioral patterns hidden inside that data.

QuantYou aims to bridge that gap.

The system converts natural language conversations into structured events, builds daily state representations, identifies long-term patterns, and ultimately helps users make better decisions.

---

## Marcus

Marcus is the first QuantYou agent.

Marcus acts as a conversational operating layer between the user and the QuantYou platform.

Responsibilities:

* Extract information from conversation
* Identify behavioral events
* Maintain daily state
* Request clarification when information is incomplete
* Generate summaries

Marcus does not assume missing information.

Accuracy is prioritized over completeness.

---

## Core Principles

### Natural Conversation

Users should not feel like they are filling forms.

Information should be collected through normal conversation.

### Event First

The platform stores behavioral events instead of only storing aggregated metrics.

Example:

08:00 → Water → 1200 ml

13:00 → Lunch → Completed

18:00 → Workout → Chest Day

Event-based architecture allows future analytics, pattern detection, and prediction.

### State Awareness

The system maintains an evolving representation of the user's current day.

Examples:

* Sleep
* Hydration
* Diet
* Activity
* Study
* Discipline events

---

## Initial Architecture

Frontend

↓

FastAPI

↓

Agent Layer

↓

State Manager

↓

PostgreSQL

---

## Core Components

### Conversation Manager

Stores user conversations.

### Event Extractor

Transforms conversational messages into structured events.

### State Manager

Maintains the user's current daily state.

### Analytics Layer

Future component responsible for identifying behavioral patterns.

### Prediction Layer

Future component responsible for forecasting likely behaviors.

---

## Database Strategy

The platform follows an event-driven architecture.

Initial entities:

* Users
* Conversations
* Events
* Daily States

Events are considered the source of truth.

Daily states can be derived from events.

---

## Long-Term Roadmap

### Phase 1

Conversational event collection.

### Phase 2

Daily summaries and state tracking.

### Phase 3

Behavioral pattern discovery.

Examples:

* Sleep vs workout adherence
* Meal timing vs cravings
* Study consistency trends

### Phase 4

Behavior prediction.

### Phase 5

Personalized intervention and recommendation engine.

---

## Success Criteria

QuantYou succeeds when it can answer questions such as:

* Why am I inconsistent?
* What predicts my bad days?
* What predicts my productive days?
* Which habits matter most?

The objective is not data collection.

The objective is behavioral understanding.
