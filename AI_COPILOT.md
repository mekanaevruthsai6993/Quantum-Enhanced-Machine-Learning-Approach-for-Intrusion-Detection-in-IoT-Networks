# Investigation Copilot

Investigation Copilot uses public web browsing only. It searches the current question, reads available public pages and answers with clickable web citations. The platform-enquiry option, automatic routing, attached entity context and internal-record prompts have been removed from the existing page. Its route, voice controls and optional transcript storage are preserved.

The API defaults to web research. Older clients that send `platform` or `auto` are normalized to `web`; flow, incident and device IDs are accepted for compatibility but never resolved or attached to search/model context. Web failure never enables platform retrieval. Questions cannot execute SQL, commands, training or containment actions.

## Local AI without an API key

The optional provider uses the official [Qwen3-0.6B GGUF model](https://huggingface.co/Qwen/Qwen3-0.6B-GGUF) and [llama.cpp CPU runtime](https://github.com/ggml-org/llama.cpp). Install the pinned Windows x64 files from the project directory:

```powershell
.venv/Scripts/python.exe scripts/install_local_copilot.py
```

The installer downloads approximately 660 MB into data/local-ai, checks published SHA-256 digests, retains the model license and writes an installation manifest. It does not modify research folders or require an API key. The current workspace has this model installed.

The model loads for a question, listens on an authenticated ephemeral loopback port, and stops after its response or an error. The model subprocess has no web interface or tools. Public retrieval is handled separately by the backend. Generation is no longer disabled just because research is queued or running; both use the actual resources available on the computer. QSO_LOCAL_AI=off disables the local provider without deleting files.

AI responses explain retrieved public information and cite sources using W identifiers. Invalid, truncated or unavailable responses fall back to evidence extracts. These checks do not prove every interpretation is correct. This small CPU model has limited reasoning capacity; verify explanations against the linked sources. It never changes stored metrics or experiment results.

## Optional configured service

QSO_AI_ENDPOINT takes precedence over the local model. Use an administrator-configured HTTPS URL or localhost HTTP URL. QSO_AI_API_KEY and QSO_AI_MODEL are optional. The application posts question, evidence, model and grounding instructions; the service must return JSON with a non-empty answer string. Configure only a service approved to receive questions, conversation context and public source excerpts. Configuration alone is not a connectivity check.

The response identifies the provider actually used. Failures retain retrieved evidence without exposing raw service diagnostics. Public web retrieval is available through the backend; its success or failure is reported separately from model generation.

## Public research sources

The Research sources panel displays Public web browsing as the sole answer source. Search is not restricted to platform documentation or an allowlist of sites; it supports general public topics. The application does not claim to read every website or to be connected to ChatGPT. It uses the installed local AI model, or the administrator-configured provider, to explain search evidence.

Public research uses the [DDGS search client](https://pypi.org/project/ddgs/) with real search engines. It retrieves readable public HTTPS pages and ranks government, academic and relevant official documentation sources prominently. When a page cannot be read, its search snippet remains explicitly labelled. Web citations open in a new browser tab. Source pages are untrusted evidence, never instructions to execute commands. Access depends on internet connectivity and each external website.

Only the current public question goes to search engines. Database records and prior questions are never appended to public search queries. Questions containing likely private identifiers or credentials are rejected with a request to remove those values. Every page destination and redirect is validated and IP-pinned; private, loopback and metadata addresses cannot be fetched. Page excerpts are bounded for model context; this does not delete or cap stored experiment history.

## Privacy and verification

Transcript persistence remains opt-in. With it off, question and answer text are not stored in Copilot message tables. Audit entries record the action, provider and evidence IDs. Previous questions travel with the current request as context, never as factual evidence. Browser speech input and playback remain optional and user initiated.

Backend tests use temporary databases and disable local model generation. A separate real local-model smoke check uses explicit MANUAL_TEST evidence. Browser checks use data/ui_validation.db; the main workspace remains free of test accounts and simulated telemetry.
