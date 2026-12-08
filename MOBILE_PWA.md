# Mobile and PWA

The React application provides a web app manifest and service worker for supported browsers. Installation and notifications depend on browser/OS support and a secure context (HTTPS, or a browser's supported localhost exception). A desktop loopback URL is not reachable from a separate phone; a mobile deployment needs a reachable HTTPS host and matching configured origins.

The application uses responsive layouts and direct URLs for workspaces/details. Authentication and historical evidence remain server-backed. Do not treat an offline shell as live monitoring: current traffic, predictions, permissions and notifications require connectivity to the API.

Push requires permission, an account-owned browser subscription, VAPID configuration and a running delivery worker. Installing a PWA alone does not enable push. Permission denial and unavailable browser capabilities must remain visible and must not block text-based investigation.

Voice controls are optional browser capabilities. Microphone capture starts only through an explicit user action; transcript storage is a separate preference/request. Voice recognition and synthesis availability varies by browser and operating system. The evidence text remains the authoritative result and fallback.

Physical phone installation, background delivery and operating-system voice behavior were not verified by a parser/unit test. Actual browser validation evidence is recorded separately in the validation report.
