---
source: KNOWLEDGE-BACKEND.md
sections: "§ Messaging"
last_synced: YYYY-MM-DD
tokens_estimate: 450
related: [env-vars]
---

# RabbitMQ

> **Example chunk.** Populate with your event catalogue.

Client: `amqp091-go`. Used for async email + domain events.

## Config

- Host / port: `RABBITMQ_HOST` / `RABBITMQ_PORT` (default `5682` host, `5672` container).
- Credentials: `RABBITMQ_USER` / `RABBITMQ_PASSWORD` (default guest/guest).
- Exchange: `RABBITMQ_EXCHANGE` (default `main_event_bus`).
- Management UI: `http://localhost:15682`.

## Status (reference)

Often disabled by default in local dev (commented out in `docker-compose.yml`). Publisher is **nil-safe**: returns an error rather than panicking when the channel is nil.

## Publishers (typical)

- `UserPublisher` — events: `user.register`, `user.reset_password`.
- `OrderPublisher` (optional, if you have commerce) — `order.created`, `order.payment_verified`, `enrollment.created`, `order.expired`.

Generic publisher:

```go
publisher := messaging.NewPublisher[model.RegisterEvent](channel, exchange)
publisher.Publish("user.register", event)
```

## Consumers

Often not wired as separate workers in the starter — email send happens inline via `sendEmailAsync` goroutines + direct SMTP. The RMQ path is reserved for future scale-out.

## Fallback

If RMQ unavailable:
- `Publish()` returns an error, is logged.
- Emails still go out via direct SMTP.

## Related

- `backend/env-vars.md`
