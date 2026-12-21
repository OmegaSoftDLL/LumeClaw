# `core/telemetry/` — Local OpenTelemetry GenAI Telemetry

> 100% pure-Lume, zero-Docker, zero-unsafe observability module aligned with **OpenTelemetry GenAI Semantic Conventions**.

## Modules
- **`otel_genai.src`**: Portable W3C `traceparent` generator (`traceId` 32-hex, `spanId` 16-hex), skew-clamped `QF_LIA` duration math (`lc_otel_duration_ms`), GenAI span builder (`chat`, `execute_tool`, `rag.search`, `mcp.call`, `build.verify`), automatic error secret redaction via `core/security/redactor.src`, and OTLP `resourceSpans` JSON exporter.

## Design Choice
Uses zero OS-specific syscalls (unlike Linux-oriented `std/observe` wall-clock bindings) so telemetry compiles and certifies cleanly on both Windows and Linux with **0 unsafe lines**.
