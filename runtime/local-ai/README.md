# `runtime/local-ai/` — 100% Local Sovereign AI & Voice Companion

## Responsibility
Delivers zero-cloud local intelligence: native embeddings, zero-Cohere local reranker, optional `lume_llm_core.src` 1-bit/ternary/LFM3 inference, SHA-256 verified local model downloads, WinRT/local OCR, Whisper STT, Piper/SAPI TTS, and hands-free Voice Companion with VAD & barge-in.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/local-embeddings.ts`, `local-reranker.ts`, `local-models-manager.ts`, `local-ocr.ts`, `local-tts.ts`
- `electron/main/voice-engine.ts`, `voice-companion.ts`, `cartesia-engine.ts`
- `electron/main/embedding-provider.ts`

## Planned Pure-Lume Modules
- `embeddings.src` — `lume-local-hash-v1` offline fallback + Ollama/local HTTP embeddings (`768d`/`1536d`)
- `reranker.src` — Pure-Lume BM25 + lexical + cosine hybrid reranker (zero Cohere dependency)
- `lume_llm_adapter.src` — Optional wrapper around Lume's `lume_llm_core.src` (1-bit/ternary MAC, LFM3, Colibri MoE)
- `models_manager.src` — On-demand SHA-256 verified Whisper/Piper/Ollama model registry (`local_models_registry`)
- `gguf_inspector.src` — Pure-Lume GGUF `v2`/`v3` 24-byte binary header parser & `QF_LIA` RAM estimator
- `dlpack_finetune_spec.src` — Opt-in LoRA/QLoRA fine-tuning job validator for zero-copy `std/cpython` (`python_dlpack`) handoff
- `ocr.src` — WinRT OCR (`pt-BR`/`en-US`/`it-IT`) via `os-bridge` + scanned PDF extraction
- `voice_companion.src` — **`use std/audio`** WASAPI (`"mic"` + `"loopback"`) + local Whisper/OpenAI STT, SAPI/Piper/ElevenLabs/Cartesia TTS, RMS/ZCR VAD, barge-in, foreground/clipboard/OCR context

## Lume Contracts & OS-Bridge Boundaries
- Downloaded model blobs must match expected SHA-256 before activation (`core/crypto/`).
- Audio capture/playback, SAPI TTS, and WinRT OCR cross `desktop/os-bridge/` behind `[I0003]` bounds.

## Verification Gates
- `lume test` deterministic embedding vectors, reranker precision, SHA-256 mismatch refusal, and VAD/barge-in state machine tests.
