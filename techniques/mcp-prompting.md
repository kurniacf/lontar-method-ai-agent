# Meta-Cognition Prompting (MCP)

> Self-evaluate the quality of your own reasoning before acting.

## When to Use
- Before committing to a significant change
- When you're unsure if your approach is correct
- Code review (review your own work before presenting)
- After bug fix (verify the fix addresses root cause)

## Format
```
Before implementing, evaluate:
1. ASSUMPTION CHECK: What am I assuming? Is each assumption valid?
2. ALTERNATIVE CHECK: Are there better approaches I haven't considered?
3. RISK CHECK: What could go wrong with this approach?
4. COMPLETENESS CHECK: Am I missing any edge cases?
5. CONSISTENCY CHECK: Does this match existing patterns in the codebase?
```

## the target project Example: Adding Payment Gateway

```
Planning to integrate Midtrans payment:

ASSUMPTION CHECK:
- Assuming Midtrans snap.js for frontend → Valid, standard approach
- Assuming webhook for payment notification → Valid, Midtrans uses POST webhook
- Assuming existing Order entity is sufficient → CHECK: does it have transaction_id field?
  <!-- TODO(sanitize): verify this column-name reference is generic enough for the public template — currently Midtrans-specific but no secret value leaked -->
  → No! Need to add midtrans_transaction_id to order entity

ALTERNATIVE CHECK:
- Could use Xendit instead → Both viable, Midtrans more common in Indonesia
- Could use server-to-server instead of snap → Snap is simpler, good for MVP

RISK CHECK:
- Webhook security: Must verify Midtrans signature
- Idempotency: Same notification can arrive multiple times
- Race condition: Payment + order expiry cron could conflict

COMPLETENESS CHECK:
- Happy path: checkout → snap → pay → webhook → verify → enroll ✓
- Cancel path: user cancels in snap → handle cancellation ✓
- Expire path: snap timeout → order stays pending → cron expires ✓
- Refund path: admin refund → NOT IN SCOPE for MVP

CONSISTENCY CHECK:
- Other handlers return ApiResponse{} format → Yes, follow same
- Payment operations use transactions → Yes, wrap in DB transaction
- Async operations use RabbitMQ → Should publish enrollment event via RabbitMQ ✓
```
