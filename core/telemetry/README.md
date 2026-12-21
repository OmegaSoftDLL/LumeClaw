# `core/telemetry/` — Local OpenTelemetry GenAI Telemetry

> 100% pure-Lume, zero-Docker, zero-unsafe observability module aligned with **OpenTelemetry GenAI Semantic Conventions**.

## Modules
- **`otel_genai.src`**: Portable W3C `traceparent` generator (`traceId` 32-hex, `spanId` 16-hex), skew-clamped `QF_LIA` duration math (`lc_otel_duration_ms`), GenAI span builder (`chat`, `execute_tool`, `rag.search`, `mcp.call`, `build.verify`), automatic error secret redaction via `core/security/redactor.src`, and OTLP `resourceSpans` JSON exporter.
- **`observe_bridge.src`**: Live native `std/observe` bridge (confirmed working on Windows in Lume `2026.51.25`, item `425`) emitting real Prometheus `0.0.4` counters, gauges, and histograms (`lumeclaw_genai_requests_total`, `lumeclaw_genai_tokens_input_total`, `lumeclaw_genai_tokens_output_total`, `lumeclaw_genai_cost_micro_usd`, `lumeclaw_genai_duration_seconds_*`) paired with W3C `traceparent` and redacted OTLP JSON.

## Design Choice
`otel_genai.src` stays syscall-free for pure portability (`0` unsafe lines), while `observe_bridge.src` layers real `std/observe` production metrics (`0` unsafe lines in project code) directly on top.
