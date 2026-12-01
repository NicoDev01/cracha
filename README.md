<div align="center">

<a href="https://cracha-app.com/en"><img src=".github/readme/banner.png" alt="CraCha – Don't ask the internet. Ask the website." width="100%"></a>

<br>

<a href="https://cracha-app.com/en"><img src="https://img.shields.io/badge/Live-cracha--app.com-FF8904?style=for-the-badge&logo=cloudflare&logoColor=white" alt="Live at cracha-app.com"></a>
&nbsp;
<a href="https://cracha-app.com/en/pricing"><img src="https://img.shields.io/badge/Try_it-100_free_credits-111111?style=for-the-badge" alt="100 free credits"></a>

<a href="https://github.com/NicoDev01/cracha/actions/workflows/ci.yml"><img src="https://github.com/NicoDev01/cracha/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
<a href="https://github.com/NicoDev01/cracha/actions/workflows/deploy.yml"><img src="https://github.com/NicoDev01/cracha/actions/workflows/deploy.yml/badge.svg" alt="Deploy"></a>
<img src="https://img.shields.io/badge/Next.js-16-000000?logo=nextdotjs&logoColor=white" alt="Next.js 16">
<img src="https://img.shields.io/badge/React-19-149ECA?logo=react&logoColor=white" alt="React 19">
<img src="https://img.shields.io/badge/TypeScript-strict-3178C6?logo=typescript&logoColor=white" alt="TypeScript">
<img src="https://img.shields.io/badge/Cloudflare-Workers_·_AI_Search_·_Durable_Objects-F38020?logo=cloudflare&logoColor=white" alt="Cloudflare">
<img src="https://img.shields.io/badge/Python-3.12-3776AB?logo=python&logoColor=white" alt="Python 3.12">
<img src="https://img.shields.io/badge/Modal-serverless_crawler-7FEE64" alt="Modal">
<img src="https://img.shields.io/badge/Supabase-Auth_·_Postgres-3FCF8E?logo=supabase&logoColor=white" alt="Supabase">
<img src="https://img.shields.io/badge/Stripe-credits-635BFF?logo=stripe&logoColor=white" alt="Stripe">

### Paste a link. CraCha reads every subpage. You ask, and every answer links to its source.

[Demo](#-see-it-in-action) · [Features](#-features) · [Architecture](#%EF%B8%8F-architecture) · [Link to answer](#-from-link-to-answer) · [Engineering](#-engineering-highlights) · [Evaluation](#-evaluation) · [Run it](#-run-it-locally)

<br>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/readme/stats-dark.png">
  <img src=".github/readme/stats-light.png" alt="Up to 500 subpages per crawl · about 1 s until the answer model streams its first word · 770+ automated tests · no always-on servers" width="100%">
</picture>

</div>

## 🔎 Why CraCha?

The answer is usually on the website. It's just on subpage 74, behind three menus, in a PDF-like wall of text or on a page no search engine ranks. General AI search answers from whatever the web index happens to hold, and often can't say where a sentence came from.

CraCha takes the opposite route: **you give it one website, it reads all of it, and it answers only from that site.** Every claim carries a numbered marker that links to the exact page. If the site doesn't say it, CraCha says so instead of guessing.

Typical uses: getting up to speed on a client's or employer's website, asking hundreds of pages of product documentation a precise question, or checking your own draft, offer or price list against what the website actually says.

CraCha is an independent project, designed, built and run end to end by one developer: product, UI, crawler, retrieval, billing, infrastructure, CI/CD, marketing site and even the promo videos (rendered from code with Remotion). It is **live at [cracha-app.com](https://cracha-app.com/en)** in German and English.

## 🎬 See it in action

<div align="center">

<a href="https://cracha-app.com/en"><img src=".github/readme/demo.webp" alt="CraCha in 20 seconds: paste a link, CraCha reads 180 subpages, a question gets an answer with a link to the source page" width="88%"></a>

<sub>The 20-second spot from the landing page, rendered with <a href="video/">Remotion</a>. The app UI is in German and English.</sub>

</div>

| 1 · Paste a link | 2 · CraCha reads | 3 · You ask |
|---|---|---|
| Enter a start URL. CraCha analyses the site first (sitemap, robots.txt, size) and shows the maximum cost in credits before you start. | A crawler on Modal follows sitemaps and internal links, renders JavaScript in Chromium and turns every page into clean Markdown. Pages are indexed **while** the crawl is still running. | Hybrid search finds the right passages, a reranker sorts them, and the answer streams in with numbered sources: title, URL and the snippet it came from. |

## ✨ Features

<table>
<tr>
<td width="50%" valign="top">

#### 🕸️ Read a whole website
- **Recursive, sitemap or single-page** crawls, up to **500 pages** and 5 levels deep
- **Include / exclude patterns** to keep a crawl on `/docs` or away from `/blog`
- **Live progress**: pages read, latest pages, skipped pages with the reason
- **Re-crawl** keeps the index in sync: unchanged pages aren't re-embedded, removed pages are deleted

</td>
<td width="50%" valign="top">

#### 💬 Ask with sources
- Answers **only from the crawled site**, with `[n]` markers linking to the page
- **Overview questions** (_"Who is on the team?"_, _"Which commands exist?"_) read the whole list page instead of three random chunks
- **Follow-up questions** keep the conversation's context
- **Bring your own key**: answer with your own model key, held in memory only

</td>
</tr>
<tr>
<td width="50%" valign="top">

#### ✅ Content Check
- Paste a draft, an offer or a price list
- CraCha flags **contradictions and outdated statements** against the website, each with its source

</td>
<td width="50%" valign="top">

#### 🔐 Account & billing
- Email and Google sign-in via **Supabase**, server-side chat history, self-service **account deletion**
- **Credits instead of a subscription**: 1 credit per page, 5 per question, 100 free to start, packages via **Stripe**
- Up to **25 knowledge bases** per account, each one fully separate

</td>
</tr>
</table>

## 🏗️ Architecture

Three deployable services and a database, all serverless. Nothing runs while nobody uses the product.

```mermaid
flowchart TB
    U(["👤 Browser"])
    ST["💳 Stripe"]
    SB[("🐘 Supabase<br/>Auth · Postgres<br/>credits · limits · history")]
    LLM["🤖 Answer models<br/>OpenRouter → Workers AI"]

    subgraph CF["☁️ Cloudflare"]
        direction LR
        FE["<b>Frontend Worker</b><br/>Next.js 16 via OpenNext<br/>API routes · SSR · i18n · cron"]
        RAG["<b>RAG Worker</b><br/>retrieval · ingest · ownership"]
        subgraph ST2[" "]
            direction TB
            DO[("Durable Object<br/>coordinator per KB")]
            KV[("KV<br/>registry · query cache")]
            AIS[("AI Search<br/>instance per KB")]
        end
        FE -- service binding --> RAG
        RAG --> DO
        RAG --> KV
        RAG --> AIS
    end

    subgraph MO["🐍 Modal"]
        direction LR
        API["FastAPI<br/>analyze · crawl · status"] --> CR["Crawl4AI + Chromium<br/>HTTP fallback"]
    end
    WEB(["🌐 Public website"])

    U --> FE
    ST -. webhook .-> FE
    SB <--> FE
    LLM -- streamed answer --> FE
    FE -- start crawl --> API
    CR -- page batches --> RAG
    CR -- SSRF-safe egress --> WEB
```

| Layer | Technology |
|---|---|
| **Frontend** | Next.js 16 (App Router), React 19, TypeScript, Tailwind CSS 4, Radix UI, TanStack Query, Zustand, Motion/GSAP, next-intl (DE/EN with localized slugs) |
| **Edge runtime** | Cloudflare Workers via OpenNext, KV, service bindings, an hourly cron trigger |
| **Retrieval** | RAG Worker on Cloudflare: AI Search (chunking, `bge-m3` embeddings, BM25, reciprocal rank fusion, `bge-reranker-base`), a Durable Object per knowledge base |
| **Crawler** | Python 3.12, FastAPI, Crawl4AI with headless Chromium, httpx, Pydantic, running on Modal (scale to zero, job queue, `modal.Dict` for status) |
| **Answer models** | DeepSeek V4.1 Flash via OpenRouter, pinned to non-China hosts with `data_collection: deny`, falling back to GPT-6 Luna and then Llama 4 Scout on Workers AI |
| **Data & auth** | Supabase Auth and Postgres: credits ledger, rate limits, quotas, chat history, auth hooks, 16 migrations with SQL assertion tests |
| **Payments** | Stripe Checkout, webhook with signature check, payment reconciliation |
| **Observability** | Workers Logs, structured JSON events, Sentry in the browser, Modal app logs |
| **CI/CD** | GitHub Actions: four test jobs on every push, ordered production deploy with preflight and smoke test |

## 🔄 From link to answer

```mermaid
sequenceDiagram
    autonumber
    actor User
    participant FE as Frontend Worker
    participant PG as Supabase Postgres
    participant MO as Modal crawler
    participant RAG as RAG Worker
    participant AIS as AI Search
    participant LLM as Answer model

    User->>FE: Start URL + crawl options
    FE->>MO: analyze (sitemap, robots.txt, size)
    MO-->>FE: estimate
    FE->>PG: reserve slot, hold credits (atomic)
    FE->>MO: start crawl job
    loop while crawling
        MO->>MO: fetch, render, clean to Markdown
        MO->>RAG: batch of pages (every 25 pages or 5 s)
        RAG->>AIS: upload changed pages only
    end
    MO->>RAG: finalize, delete pages that are gone
    MO->>FE: settle: charge pages actually indexed, release the rest
    User->>FE: Question
    FE->>PG: rate limit + charge 5 credits
    FE->>RAG: query (with conversation history)
    RAG->>AIS: hybrid search + rerank
    RAG-->>FE: packed context + sources
    FE->>LLM: grounded prompt, web content marked untrusted
    LLM-->>User: streamed answer with [n] sources
```

## 🧠 Engineering highlights

The parts that don't show up in a screenshot but decide whether the answers are right.

<table>
<tr>
<td width="50%" valign="top">

#### 🎯 Retrieval that understands websites
- **Overview detection.** _"List all team members"_ shares no word with `/team`. CraCha finds the list page through URL ancestry and through pages that name the entries of other hits, then reads it **whole** so no name is missing ([`search.ts`](workers/rag-api/src/search.ts)).
- **Section context in every chunk.** Each chunk carries its page title and heading path, so a chunk that says _"costs 49 €"_ still knows what costs 49 €.
- **Context packing** with at most two chunks per page, overlap removal and a whole-site outline for _"summarize this site"_ questions.
- **Recency ranking** from extracted publish dates for _"What's the latest post?"_.
- **Query cache keyed on the index version**, so a re-crawl never serves stale answers.

</td>
<td width="50%" valign="top">

#### 🕸️ A crawler for the real web
- **Browser pass with an HTTP fallback.** Chromium renders JavaScript sites; if it times out or finds nothing, a plain HTTP crawl takes over without counting a page twice ([`crawl.py`](services/crawler/cracha_crawler/crawl.py)).
- **Markdown that survives chunking**: tables restored from the DOM, code fences cleaned, duplicate tables of contents and navigation blocks removed, links stripped from prose ([`normalize.py`](services/crawler/cracha_crawler/normalize.py)).
- **Canonical URLs**: tracking parameters dropped, `www` twins and hash routes merged, `<link rel="canonical">` respected.
- **Streaming ingest.** Pages go to the index during the crawl, in batches of 25 or after 5 s, three uploads in parallel.
- **Warm start.** Filling in the crawl form wakes a container, which removed about 7 s of cold start from the critical path.

</td>
</tr>
<tr>
<td width="50%" valign="top">

#### 🛡️ Security
- **SSRF protection at socket level.** A custom `httpcore` network backend resolves the host, rejects private, loopback, link-local and multicast addresses and connects to the **checked IP**, so DNS rebinding can't slip in between check and connect. Chromium goes through a local filtering proxy ([`security.py`](services/crawler/cracha_crawler/security.py)).
- **Tenant isolation**: one AI Search instance per knowledge base, ownership checked before every search, crawl, change and delete.
- **Prompt-injection aware.** Crawled content is marked untrusted in the prompt; the eval set contains pages with injected instructions.
- **Abuse limits in Postgres**: per-account windows for crawls, chat, analysis and checkout, plus a sign-up hook that rejects disposable email domains.

</td>
<td width="50%" valign="top">

#### 💳 Correct money, under failure
- **Hold, then settle.** A crawl holds credits for its page limit up front; at the end only the pages actually indexed are charged, and the rest is released. A sweep settles jobs whose container died.
- **Atomic quotas.** Slot allocation runs in one transaction with advisory and row locks, so parallel requests can't exceed 25 knowledge bases.
- **Serialized operations.** A Durable Object per knowledge base runs one operation at a time and journals interrupted ones, so a retry finishes the work instead of duplicating it ([`coordinator.ts`](workers/rag-api/src/coordinator.ts)).
- **Stripe reconciliation** reads the latest state from Stripe, so delayed or out-of-order webhooks, refunds and disputes still end in the right balance.

</td>
</tr>
<tr>
<td colspan="2" valign="top">

#### 🧪 How it's built
- **Measured, not guessed.** Retrieval settings, the reranker and the answer model were chosen from eval runs. DeepSeek V4.1 Flash replaced Llama 4 Scout after the model eval: every answer grounded in its sources, half the token price and about 1 s to the first word.
- **Every claim in the code has a reason next to it.** Comments record the measurement or incident behind a constant, e.g. why the crawler's user agent includes a contact URL (Wikimedia answers 403 without one).
- **Release safety.** The deploy refuses to run if a GitHub secret is empty (an empty value would overwrite a working production secret), deploys RAG Worker → crawler → frontend in order, and finishes with a smoke test against the live site.
- **Bilingual by design.** German and English with localized slugs, browser-language detection and per-language share images.

</td>
</tr>
</table>

## 📏 Evaluation

Answer quality is tested against real, indexed knowledge bases with [`evals/evaluate.py`](evals/evaluate.py), in two stages:

1. **Retrieval**: Recall@1/3/5/8 and MRR of the expected source page, plus required and forbidden context terms.
2. **Answers**: real chat calls checked for citations, required facts, list completeness and invented totals.

The curated set has **40 cases over four fictional, purpose-written sites** (museum, CLI docs, course catalog, garden guide), covering facts, numbers, negation, comparisons, enumerations, follow-ups, questions in another language, unanswerable questions and injected instructions. Why stage 2 matters: on one site, retrieval delivered all 34 team members, and the answer still listed 32 because the model merged three people into one bullet. Details in [`evals/README.md`](evals/README.md).

## ✅ Quality gate

Every push and pull request runs [CI](.github/workflows/ci.yml); a push to `main` then deploys through [Deploy](.github/workflows/deploy.yml).

| Job | What runs |
|---|---|
| **frontend** | `npm audit`, ESLint, `tsc`, Vitest, production build |
| **rag-worker** | `tsc`, Vitest (incl. Durable Object lifecycle, ownership and offline retrieval scenarios), `npm audit` |
| **crawler** | Ruff, pytest with a real Chromium (crawl, normalize, SSRF, ingest, settlement) |
| **billing** | SQL assertions against a real Postgres 17: credits, quotas, chat history, account deletion |

About **770 automated tests** in total across TypeScript, Python and SQL.

## 📂 Project structure

```
cracha/
├── src/                 # Next.js app: marketing site, dashboard, API routes
│   ├── app/[locale]/    #   localized routes (DE/EN): landing, pricing, blog, dashboard, auth
│   ├── app/api/         #   chat, crawl queue, knowledge bases, credits, Stripe, account
│   ├── components/      #   UI (landing, dashboard, chat)
│   ├── lib/server/      #   credits, generation & model chain, crawler client, reconciliation
│   └── i18n/            #   routing, localized paths, messages
├── workers/rag-api/     # RAG Worker: retrieval, ingest, Durable Object coordinator
├── services/crawler/    # Python crawler on Modal: Crawl4AI, normalization, SSRF guard
├── supabase/            # Postgres migrations and SQL assertion tests
├── evals/               # Retrieval and answer evaluation, fixtures, curated cases
├── video/               # Remotion promo and explainer videos
├── scripts/             # Release preflight, smoke test, OG images, billing test runner
├── custom-worker.ts     # OpenNext worker + hourly cron handler
└── docs/                # Architecture, deployment, audits (German)
```

## 🚀 Run it locally

**Prerequisites:** Node.js 22, Python 3.12, a Cloudflare account (Workers, KV, AI Search), a Supabase project and a [Modal](https://modal.com) account.

```bash
git clone https://github.com/NicoDev01/cracha.git
cd cracha

# Frontend
npm ci
cp .env.example .env.local          # Supabase URL/keys, worker URL
npm run dev

# RAG Worker
npm --prefix workers/rag-api ci
cp workers/rag-api/.dev.vars.example workers/rag-api/.dev.vars

# Crawler
python -m pip install -e "services/crawler[dev]"
modal serve services/crawler/modal_app.py
```

Secrets live in Cloudflare, Modal and GitHub Actions, never in the repository. Names and deploy order are in [docs/deployment.md](docs/deployment.md).

<details>
<summary><b>Useful scripts</b></summary>

| Command | What it does |
|---|---|
| `npm run dev` | Next.js dev server (Turbopack) |
| `npm run check` | Lint, typecheck and tests for frontend and RAG Worker |
| `npm run preview` | OpenNext build, served by Wrangler like production |
| `npm run crawler:test` | Crawler test suite |
| `npm run evals:test` | Evaluator self-tests |
| `python scripts/test-billing.py` | SQL billing assertions against Postgres |
| `npm --prefix video run studio` | Remotion studio for the promo videos |

</details>

## 📚 Documentation

- [System architecture](docs/architecture.md) (German)
- [Deployment](docs/deployment.md) (German)
- [Security](SECURITY.md) (German)
- [Crawler service](services/crawler/README.md) · [Evaluation](evals/README.md) · [Videos](video/README.md)

## 👋 About

CraCha is built and maintained by **[Nico](https://github.com/NicoDev01)** as an independent project. Try it at **[cracha-app.com](https://cracha-app.com/en)**.

Questions or feedback? [Open an issue](https://github.com/NicoDev01/cracha/issues).

<sub>© 2026 Nico. All rights reserved. The source code is public for reference and portfolio purposes; it is not licensed for reuse or redistribution.</sub>
