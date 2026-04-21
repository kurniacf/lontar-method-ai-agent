---
source: KNOWLEDGE-BACKEND.md
sections: "§ Entity Definitions"
last_synced: YYYY-MM-DD
tokens_estimate: 2400
related: [architecture, repositories, migrations]
---

# Entities

> **Example chunk.** Replace with your project's entities. Keep one entity per table, one table per entity (aggregate roots aside).

All entities live under `internal/entity/`. Conventions:
- **UUID primary keys** (`uuid.UUID`, default `gen_random_uuid()`).
- **Custom soft-delete**: `is_deleted bool` + `deleted_at *time.Time` — NOT GORM's built-in `gorm.DeletedAt`.
- **Audit fields** embedded via an `Audit` struct (`CreatedAt`, `UpdatedAt`, `DeletedAt`, `IsDeleted`).

## Audit (embedded)

```go
type Audit struct {
    CreatedAt time.Time
    UpdatedAt time.Time
    DeletedAt *time.Time
    IsDeleted bool
}
```

## Auth / RBAC entities

| Entity | Table | Key fields |
|--------|-------|-----------|
| **User** | users | ID, Code, Email (unique), Password (bcrypt), Avatar, RoleID, IsActive, IsVerified, OAuth fields, BannedAt, Preferences JSONB |
| **RoleEntity** | roles | ID, Name (unique), DisplayName, HierarchyLevel, IsSystem, Permissions[] (M2M) |
| **PermissionEntity** | permissions | ID, Name, DisplayName, Module |
| **RefreshToken** | refresh_tokens | ID, UserID, Token (unique), ExpiryAt, IsRevoked |
| **UserSession** | user_sessions | ID, UserID, Device + network + last-active |
| **PasswordHistory** | password_histories | ID, UserID, PasswordHash — last N kept |
| **UserActivityLog** | user_activity_logs | ID, UserID, Action, Category, Metadata JSONB, IP, UserAgent |

## Domain entities (example slots)

| Entity | Table | Key fields |
|--------|-------|-----------|
| **{{DomainEntity1}}** | {{table_plural}} | ID, Code, Name, Slug, Status, ForeignKey-IDs |
| **{{DomainEntity2}}** | {{…}} | {{…}} |

## Marketplace / commerce entities (if applicable)

| Entity | Table | Key fields |
|--------|-------|-----------|
| **Cart / CartItem** | carts, cart_items | User (unique) + Items (composite unique on product) |
| **Order / OrderItem** | orders, order_items | Code, Status, totals, payment fields (incl. gateway `snap_token`, `payment_type`, `expiry_time`) |
| **{{EnrollmentOrSubscription}}** | {{…}} | Code, UserID, StatusTransitions, ProgressPercentage |
| **PaymentSetting** | payment_settings | Method / provider / channels (JSONB) / mode (sandbox vs production) |

## Certificate / credentialing entities (if applicable)

| Entity | Table | Key fields |
|--------|-------|-----------|
| **Certificate** | certificates | Code (verification-URL safe), Type (completion vs competency), Status (issued / revoked), PDFPath, QRCodeURL |
| **CertificateTemplate** | certificate_templates | Layout + signature positions |

## Relationships diagram (example)

```
DomainRoot 1─N DomainChild 1─N DomainLeaf
                            └─ 1─1 RelatedAggregate

User 1─N Enrollment N─1 DomainRoot
         Enrollment 1─1 Certificate
User 1─1 Cart 1─N CartItem
User 1─N Order 1─N OrderItem
User N─1 RoleEntity N─M PermissionEntity
```

## Related

- `backend/migrations.md` — DDL evolution
- `backend/repositories.md` — how each entity is queried
