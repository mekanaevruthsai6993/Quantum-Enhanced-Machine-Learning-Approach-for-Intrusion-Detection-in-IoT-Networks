# Notifications

Model-predicted attacks can create correlated incidents and alerts. A notification references its alert, and each active user receives a separate recipient/read-state row. In-app availability is recorded independently of external delivery. Notification content retains the incident's source mode and directs the analyst to stored evidence.

Push and email are opt-in preferences. High/critical alerts create queued external deliveries only for enabled channels; disabled channels have explicit disabled status. The background worker processes queued attempts and persists status, time, attempt count and failure detail. A missing provider or subscription never becomes a fabricated delivery success.

For Web Push, configure `QSO_VAPID_PRIVATE_KEY`, `QSO_VAPID_PUBLIC_KEY` and `QSO_VAPID_SUBJECT` in `.env`, then grant notification permission and subscribe from a supported secure browser. The endpoint accepts approved HTTPS browser push hosts. Revoked/expired subscriptions are disabled on provider 404/410. Subscriptions belong to individual users and can be removed.

For email, configure `QSO_SMTP_HOST`, `QSO_SMTP_PORT`, `QSO_SMTP_FROM` and credentials when required. The user must enable email and supply their actual recipient address. SMTP uses STARTTLS. No external messages are sent by the automated local validation suite.

Administrators can create, enable and disable escalation policies by severity, delay and recipient role. The worker checks open unacknowledged alerts approximately once a minute, routes to active users in the selected role, and deduplicates each policy per incident. In-app delivery is immediate; external channels retain recipient opt-in. Role routing, policy permissions and duplicate prevention are verified with isolated fixtures. Snoozed alerts return to open when their stored snooze deadline passes.

Scheduled delivery retries, calendar/on-call integration and escalation semantics beyond these independent role policies are not implemented. Delivery failures remain visible; an in-app alert is not proof that a phone or email recipient received it.
