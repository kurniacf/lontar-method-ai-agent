# Zero-Shot Concept Fusion (ZCF)

> Combine multiple concepts/patterns without needing prior examples — apply knowledge from one domain to another.

## When to Use
- Implementing features similar to existing ones but in a different domain
- Applying a pattern from FE to BE or vice versa
- Building something new using existing codebase patterns as a template

## Format
```
KNOWN PATTERN: [Existing pattern in codebase]
NEW DOMAIN: [Where to apply it]
FUSION: [How to adapt the pattern]
DIFFERENCES: [What needs to change]
```

## the target project Example: Build Notification System (doesn't exist yet)

```
KNOWN PATTERN: ActivityLog entity + RabbitMQ publisher
  - ActivityLog: entity with userId, action, metadata (JSONB), timestamps
  - RabbitMQ: user_publisher.go publishes events to main_event_bus
  - Consumer: processes events asynchronously

NEW DOMAIN: Real-time notifications for users

FUSION:
  Entity: Notification (same shape as ActivityLog but user-facing)
    - id, userId, title, message, type, isRead, metadata, createdAt
  Publisher: Reuse RabbitMQ pattern from user_publisher.go
    - Add notification_publisher.go to gateway/messaging/
  Consumer: Process notification events
    - Store in DB + push via WebSocket (new)
  FE: Similar to activity-item.tsx component pattern
    - NotificationItem component (same props shape)
    - useNotifications() hook (same pattern as useMyActivities)

DIFFERENCES:
  - ActivityLog is admin-only audit → Notification is user-facing
  - ActivityLog has no read status → Notification needs isRead + markAsRead
  - ActivityLog is pull-only → Notification needs push (WebSocket)
  - New: WebSocket connection in AuthInitializer
  - New: NotificationBell component in DashboardHeader (already has placeholder)
```
