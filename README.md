# Envictica: Fiduciary Legal AI Governance & Runtime Engine

[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)
[![Runtime Overhead](https://img.shields.io/badge/Latency_Overhead-%3C3.2ms-00F5D4)](https://api.envictica.com)
[![Air-Gap Validation](https://img.shields.io/badge/Air--Gap-Zero_PII_Egress-00F5D4)](https://api.envictica.com)
[![Enterprise Guardrails](https://img.shields.io/badge/Circuit_Breaker-Deterministic_L4-FF4D6D)](https://api.envictica.com)

> **Decouple legal generation from model vendor liability.**  
> Zero-dependency, air-gapped developer runtime paired with an enterprise cryptographic audit plane.

---

## ⚡ The Dual-Plane Architecture

Envictica solves the fundamental tension between **rapid developer velocity** and **catastrophic enterprise liability**. Rather than an opaque LLM wrapper, Envictica operates across two decoupled planes:

```text
 ┌───────────────────────────────────────────────────────────────┐
 │               LOCAL RUNTIME WEDGE (Open-Core)                 │
 │  • Zero API Keys Required       • Zod Schema Enforcement      │
 │  • Deterministic Regex Engine   • Local In-Memory / SQLite DB │
 └───────────────────────────────┬───────────────────────────────┘
                                 │
                     TLS 1.3 Hash Tunnel (<3.2ms)
                     Zero Payload Egress (SHA-256 only)
                                 │
 ┌───────────────────────────────▼───────────────────────────────┐
 │              HOSTED CONTROL PLANE (Enterprise ARR)            │
 │  • Autonomous Circuit Breaker   • Tamper-Proof Audit Ledger   │
 │  • Multi-Sig L4 Governance      • Model Drift & ROI Radar     │
 └───────────────────────────────────────────────────────────────┘
```

1. **Local Developer Runtime (Open-Core Wedge):** Zero external dependencies, zero API keys, and instantaneous local validation for contract parsing and risk grading. Runs embedded inside your Node.js or Python backend.
2. **Hosted Control Plane (Enterprise Governance):** Cryptographically notarizes evaluations via one-way hash tunnels, enforces deterministic circuit breakers, and generates verifiable fiduciary audit proofs for General Counsel and compliance auditors.

---

## 🚀 Quick Start (Local Developer Wedge)

Install the lightweight runtime directly into your legaltech or fintech application:

```bash
npm install @envictica/runtime
```

### 1. Minimal Zero-Config Setup
Run locally with deterministic risk scoring without configuring any LLM provider keys:

```javascript
import { EnvicticaRuntime } from '@envictica/runtime';

const engine = new EnvicticaRuntime({
  strictSchema: true,
  riskThreshold: 60 // Deterministic interception floor
});

// Evaluate contract clauses with sub-millisecond local pattern matching
const assessment = await engine.evaluate({
  clauseType: "INDEMNIFICATION",
  clauseText: "Supplier liability shall be strictly uncapped for indirect damages..."
});

console.log(assessment);
// {
//   verdict: "INTERCEPT",
//   riskScore: 84.2,
//   hazardTrigger: "UNBOUNDED_INDIRECT_LIABILITY",
//   stateHash: "0x7f2a91b...8c91"
// }
```

---

## 🛡️ Enterprise Telemetry Coupling (1-Click)

Upgrade any local runtime instance into an **audited, insured enterprise node** without rewriting pipelines or exposing customer data:

```bash
ENV_SYNC_KEY=env_live_sec_994821a... node server.js
```

### 🔒 Air-Gapped Zero-Payload Guarantee
When connected to the Hosted Control Plane:
- **No Confidential Attorney-Client Privilege or PII ever leaves your runtime.**
- Only **SHA-256 evaluation digests**, execution latency (<3.2ms), and deterministic rule triggers egress.
- Mathematical isolation preserves strict client-lawyer confidentiality while satisfying SOC 2 Type II, HIPAA, and ISO 27001 audit mandates.

---

## 🏛️ Enterprise Control Plane Features

| Capability | Local Wedge (OSS) | Enterprise Control Plane |
| :--- | :---: | :---: |
| **Deterministic Parsing** | ✅ Yes | ✅ Yes |
| **Zod Schema Enforcement** | ✅ Yes | ✅ Yes |
| **Vendor Model Abstraction** | Claude / OpenAI / Gemini | Automated Multi-Provider Failover (<5ms) |
| **Circuit Breaker** | Local Warning | **Autonomous Runtime Interception (>60)** |
| **Audit Ledger** | Memory / Local SQLite | **Tamper-Proof Notarized Blockchain / Merkle Ledger** |
| **Governance Authorization** | Single-Dev | **Multi-Signature L4 Fiduciary Approvals (2-of-3)** |
| **Executive Risk Surface** | CLI Logs | **Interactive 2×2 Fiduciary Risk Matrix & Heatmaps** |
| **Litigation Proof SLA** | Self-Service | **Insured Breach & Regulatory Indemnity Cover** |

---

## 📊 Proven Benchmark Results

From the holdout evaluation benchmark (`envictica-eval-v1.3-holdout.json`):

- **1,400+ Unverified High-Risk Clauses Intercepted** prior to downstream database injection.
- **$4.2M Estimated Litigation Liability Contained** through deterministic scoring-floor overrides.
- **<3.2ms Execution Overhead** added to legal parsing pipelines.

---

## 📁 Repository Organization

```text
├── packages/
│   ├── runtime/               # Zero-dependency Node.js/Express open-core package
│   └── enterprise-bridge/     # TLS 1.3 zero-payload cryptographic telemetry client
├── control-plane/             # Hosted Python governance, drift analysis & risk matrix
├── docs/specs/                # Production specifications (Circuit Breaker, Risk Matrix)
└── eval/                      # Holdout validation datasets & automated CI pipelines
```

---

## 💼 Enterprise Licensing & Design Partnerships

Deploying Envictica across high-throughput commercial loan underwriting, M&A due diligence, or automated contract review?

- **Control Plane API**: [https://api.envictica.com](https://api.envictica.com)
- **Security & Compliance Whitepaper**: `docs/specs/autonomous-circuit-breaker-spec.md`
- **Schedule Executive Architecture Review**: [enterprise@envictica.com](mailto:enterprise@envictica.com)
