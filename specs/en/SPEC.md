---
standard: "gost"
tier: "fundamental"
version: "3.2.0"
locale: "en-us"
authority: "Standards Committee"
published_at: "2026-12-16"
---

# GOST — Fundamental Standard for Open Repositories
**Standard Version:** `3.2.0`  
**Status:** Official / Fundamental Standard  
**Reference:** ГОСТ (Государственный Стандарт / General Open Source Standard)

---

## 1. Scope and Purpose

This specification establishes the **Fundamental Standard** of the ecosystem, formalizing the general theory of standards, the four-tier normative hierarchy, requirements grammar, canonical document anatomy, and universal governance and integrity guarantees for open-source repositories.

GOST operates under the principle of perennial technological neutrality: it defines rules of validity, delegation, and enforcement without coupling to ephemeral tooling or particular implementations.

The key words **MUST**, **MUST NOT**, **SHOULD**, **SHOULD NOT**, and **MAY** in this document are to be interpreted as described in [RFC 2119](https://datatracker.ietf.org/doc/html/rfc2119).

---

## 2. General Theory of Standards and Four-Tier Hierarchy

The regulatory framework of the ecosystem is structured into four subordinate and interdependent tiers:

1. **Fundamental Tier (`tier: fundamental`):**
   - Constitutional and meta-regulatory foundation (GOST).
   - Establishes rules on the creation, validity, format, typology, and auditability of all subordinate standards.
2. **Strategic Tier (`tier: strategic`):**
   - Defines multi-year planning, development philosophy, popular autonomy, and lifecycle methodologies (e.g., 9-phase DD-TDD cycle and Day Zero genesis protocol).
3. **Tactical Tier (`tier: tactical`):**
   - Fixes approved engineering toolchains, interoperability interfaces, and universal CLI contracts.
4. **Operational Tier (`tier: operational`):**
   - Determines concrete infrastructure, storage topology, retention quotas, deployment pipelines, and supply/state services.
5. **Local Tier (`tier: local`):**
   - Custom rules and specifications declared by individual repositories (`CUSTOM.md` and `custom-rules.toml`).

### 2.1 Principle of the Closed Normative Triad
* Every regulated project formally binds to an immutable triad: `Operational X.Y.Z -> Tactical A.B.C -> Strategic D.E.F -> Fundamental G.H.I`.
* Binding to unstable channels (`-dev.XX`), floating tags (`latest`), or using the `v` prefix in version declarations is strictly prohibited.
* Updating an upper tier requires issuing a new immutable version in corresponding lower tiers, guaranteeing historical determinism and perennial auditability.

### 2.2 Principle of Linear Migration Chaining (UPGRADE.md Contract)
* Every immutable version of a standard or profile (`tier: fundamental`, `strategic`, `tactical`, or `operational`) MUST publish the canonical artifact `UPGRADE.md` in its public versioned root (`{base_url}/{version}/UPGRADE.md`).
* The artifact MUST contain strict YAML Frontmatter declaring:
  - `standard`: unique identifier of the standard or profile (e.g. `gost`, `lilya`, `kollontai`).
  - `tier`: hierarchy tier.
  - `version`: immutable semantic version of current release.
  - `replaces`: immediately preceding version replaced (linear chain link).
  - `valid_since`: minimum supported version for continuous migration trail.
  - `breaking`: boolean indicating presence of breaking contractual changes.
* Normative evolution forms a strictly linear acyclic succession graph. Issuing a version without explicitly declaring the preceding link (`replaces`) is prohibited, except for the primordial version (`0.1.0` or `1.0.0` with `replaces: null`).
* The body of `UPGRADE.md` MUST structure the transition delta into four standardized sections:
  1. Breaking Changes;
  2. Declarative Rule Mutation (`.gost/rules.toml`);
  3. Required Manual Actions;
  4. Tool-Automated Actions.
* The client resolver (Maestro) MUST validate whether the locally installed version is equal to or greater than the target version's `valid_since`. If lower, recursive resolution is immediately aborted with diagnostics requiring manual alignment to the baseline `valid_since`. For compatible repositories, the resolver recursively traverses the `replaces` chain from target to installed version, concatenating deltas in ascending chronological order to synthesize the local migration plan.

### 2.3 Strict Fail-Fast Principle and Anti-Manumission of Legacy Code
* The GOST ecosystem categorically rejects the manumission (benevolent maintenance or permissive tolerance) of deprecated and obsolete code, schemas, or configurations.
* Any contract violation, missing mandatory manifest, or schema drift **MUST** trigger an immediate, deterministic, and noisy execution abort (*hard fail*). Implementing runtime tolerance forks (*ad-hoc fallbacks*) to preserve opaque backwards-compatibility with retired standards is strictly prohibited ("either the repository is strictly conforming, or execution is halted immediately").
* **Self-Healing Diagnostics:** Every conformance failure MUST produce an intelligible diagnostic containing a canonical error code (`ERR_*`), accurately identify the violated path or field, and provide a direct normative pointer (`docs_url` or corresponding section in `UPGRADE.md`) with actionable resolution steps.
* **Exclusively Declarative Transitions:** Structural evolution and version migrations occur exclusively via the linear graph of `UPGRADE.md` and automated manifest migration tooling, never via hidden runtime compatibility branches.

### 2.4 Single Canonical Interface Principle (Routes, Configs and Flags)
* For each technical concern, API route, configuration manifest, or CLI option, there is **exactly one canonical standard** recognized by the ecosystem. Redundant variations on the same tier are prohibited (e.g., rejecting `.yaml` vs `.yml`, `rules.json` vs `rules.toml`, unversioned root files vs versioned subdirectories).
* **Strict Canonical Exceptions:**
  1. **Tiered Configuration Hierarchy:** When a tool supports multi-scope configuration, discovery follows strict precedence:
     - **1st Project Local:** Repository root or normative directory (`.gost/profile.toml`, `.cccprc`).
     - **2nd User Level (XDG):** User configuration directory at `$XDG_CONFIG_HOME/<app>/` (or `~/.config/<app>/`).
     - **3rd Host System / Built-in Default:** Host-wide configuration (`/etc/<app>/`) or built-in defaults.
     *Discovery is sequential and exclusive: the first tier found concludes resolution without cross-tier state merging.*
  2. **CLI Flags:** Every option MUST provide a semantic long form in kebab-case (`--verbose`, `--output`) and MAY provide a single-character mnemonic short form (`-v`, `-o`). Multiple competing long forms for the same option are prohibited (e.g., accepting both `--dir` and `--folder`).
  3. **Canonical First-Level Aliases:** High-frequency composite subcommands may expose a direct root alias (e.g., `cccp divan` as a canonical alias for `cccp ticket divan`), provided it is a deterministic dispatcher to the exact same internal routine, sharing contracts, parameters, and documentation without code duplication.

### 2.5 Canonical Document Anatomy and Universal Frontmatter
All normative documents MUST be authored in UTF-8 Markdown with mandatory YAML frontmatter in English declaring:
`standard`, `tier`, `version`, `locale`, `authority`, `published_at`, and the `inherits_from` block with canonical `base_url` pointing to the public portal (`https://<standard>.2lp.in/<version>/`).

### 2.6 Size Archetypes: Yoju, Honju, and Daikaju

Every repository falls under a **size archetype**, which calibrates the requirements of this standard to the project's reality. Classification is by **expected lifetime and blast radius** — never by code size or line count. The archetype is declared at the repository's inauguration (Day Zero rite) and changes only through reclassification (§2.6.3). The size archetype is an axis independent of the application archetype (`APP_TYPE`, §9.1).

#### 2.6.1 Mechanical Classification Test

Classification is mechanical and resolves in this strict order: **Daikaju first, then Yoju; whatever fits neither is Honju**.

**Daikaju triggers** — a single yes suffices:

| # | Question | Yes ⇒ |
| :---: | :--- | :--- |
| 1 | Does the project run as a continuous service (daemon, API, or always-on process)? | **Daikaju** |
| 2 | Does the project handle, store, or process other people's data? | **Daikaju** |
| 3 | Does another repository or system consume this project's output via API or contract? | **Daikaju** |
| 4 | Does the project expose a public surface accessible to third parties? | **Daikaju** |
| 5 | Does the project keep state shared between users or processes? | **Daikaju** |
| 6 | Does the project hold third parties' secrets in custody? | **Daikaju** |

**Yoju conditions** — **all** are required:

| # | Question | Required |
| :---: | :--- | :--- |
| 1 | Is the purpose single and delimited? | Yes |
| 2 | Is execution on demand or in short batches (not a continuous service)? | Yes |
| 3 | Is the data only the author's own or public non-personal data? | Yes |
| 4 | Is there no external consumer of the output? | Yes |
| 5 | Is there no public surface? | Yes |
| 6 | Would a failure produce no effect whatsoever on third parties? | Yes |

#### 2.6.2 Requirements by Archetype

| Requirement | **Yoju** (small) | **Honju** (medium) | **Daikaju** (large) |
| :--- | :--- | :--- | :--- |
| DD-TDD cycle (9 phases, ticket, branch, report) | Full — **never relaxed** | Full | Full |
| Root anatomy | Reduced to the applicable minimum | Full (§3) | Full |
| Pure domain (GOST-27) | Recommended, not required | Required | Required |
| Ports and in-memory fakes | Not required | Required | Required |
| Minimum coverage | Reduced (floor declared in the profile) | 90% (target 100% on domain) | 90% (target 100% on domain) |
| Formal API contract (OpenAPI 3.1 type-first) | — | When an API exists | **Mandatory** when an API exists |
| Adapter contract test suite | — | — | **Mandatory** |
| Backup with rehearsed restore | — | — | **Mandatory** |
| Observability (structured logs/metrics) | — | Recommended | **Mandatory** |
| Declared data migration | — | When data exists | **Mandatory** |
| Deployment with rollback | — | Recommended | **Mandatory** |
| Formal data retention | — | — | **Mandatory** |

**Honju** is the default archetype: the full text of this standard, with no reductions or additions, describes Honju.

#### 2.6.3 Archetype Promotion (Reclassification)

When a project starts meeting a trigger of a larger archetype (e.g., a Yoju gains an external consumer), the promotion **MUST** be formalized in a **dedicated reclassification ticket**, executed as a `chore` in fast-track **with a ticket** (phases 1, 2, 3, 5, 8, and 9). The ticket records the new archetype, the triggers that impose it, and the requirements that apply from then on. An archetype never changes by inertia or by an ordinary commit.

---

## 3. Philosophy and Licensing

Every GOST-compliant repository **MUST** explicitly declare its license in the root directory via a `LICENSE` file. The detailed modular technical specification is in [specs/legal/licenses.md](../legal/licenses.md).

### 2.1 Least Permissive Root License Principle
* **Root Rule:** The root `LICENSE` file **MUST** be the default, general license for the entire repository.
* In repositories with mixed artifacts (monorepos or hybrid applications), the root `LICENSE` **MUST** declare the least permissive (most restrictive) license applicable (e.g., `GPL-3.0`).
* More permissive licenses (e.g., `Apache-2.0` for sub-crates or `CC-BY-SA-4.0` for media) operate as explicit modular exceptions.

### 2.2 Repository Profile Typology
1. **Full Applications / Hybrid Monorepos (e.g., Mayak, Navalha):** Adopt `GPL-3.0` (or `AGPL-3.0` for web services) in the root `LICENSE`.
2. **Microapps & Comrades (e.g., comrades/cli):** Adopt `Apache-2.0` in the root `LICENSE` directly, without superfluous satellite files.
3. **Libraries, Protocols & SDKs:** Adopt `Apache-2.0` in the root `LICENSE` for maximum interoperability.
4. **Specifications and Norms (e.g., GOST):** Adopt `CC-BY-SA-4.0` for normative texts in the root `LICENSE`, with schemas and templates in `CC0-1.0` and logos protected via satellites.

### 2.3 Standardized Satellite Files
When artifacts require distinct legal frameworks, the following canonical files **MUST** be used in root:
* `LICENSE-MEDIA`: Creative Commons Attribution-ShareAlike 4.0 International (`CC-BY-SA-4.0`) for media, audio, video, fonts, and illustrations.
* `LICENSE-LOGO`: Creative Commons Attribution-NoDerivatives 4.0 International (`CC-BY-ND-4.0`) for trademarks, insignia, official icons, and brand logos.
* `LICENSE-APACHE`: Apache License 2.0 (`Apache-2.0`) for internal modules, sub-crates, or decoupled libraries exposed to the ecosystem.

### 2.4 Mandatory Mapping in `README.md`
Repositories with multiple artifact types or satellite licenses **MUST** include a mapping matrix in their `README.md` under `## License`, explicitly stating which paths and files fall under each license.

### 2.5 Anti-Boilerplate Principle
Each repository implements solely the licenses suited to its actual profile. Blindly copying universal boilerplate tables and empty satellite files into simple micro-utilities is strictly forbidden.

---

## 3. Minimal Root Anatomy

Every GOST repository **MUST** maintain the following minimal baseline in its root directory regardless of stack or language:

```text
.
├── .gost/
│   ├── profile.toml            # SSOT declaration of profile, version and languages (GOST-001)
│   ├── GOST.md                 # Compiled cascading specification (generated artifact)
│   ├── rules.toml              # Compiled declarative rules catalog (generated artifact)
│   ├── metadata.json           # SSOT project metadata manifest
│   └── delivery.toml           # Declarative continuous delivery manifest
├── LICENSE                     # Default legal licensing declaration (Section 3)
├── LICENSE-MEDIA               # (Optional) CC-BY-SA license for media and assets
├── LICENSE-LOGO                # (Optional) CC-BY-ND license for brand and logos
├── LICENSE-APACHE              # (Optional) Apache-2.0 license for internal libraries
├── VERSION                     # Semantic version in plain text (SemVer 2.0.0)
├── CHANGELOG.md                # Chronological change record (Keep a Changelog)
├── README.md                   # Executive summary and quickstart guide
├── .gitignore                  # Repository hygiene and ignored files
├── .editorconfig               # Canonical formatting for editors
├── site/                       # Static public documentation portal
│   ├── index.html              # Documentation entry point
│   └── _headers                # Mandatory HTTP security headers
└── .forgejo/ / .github/        # Declarative CI/CD automation
    └── workflows/ci.yml
```

---

## 4. Versioning and Changelog

### 4.1 `VERSION` File
* The repository **MUST** maintain a `VERSION` file in the root containing strictly the current project version in UTF-8 plain text with a trailing newline.
* The version format **MUST** adhere strictly to [Semantic Versioning 2.0.0](https://semver.org/) (`MAJOR.MINOR.PATCH[-PRERELEASE]`).
* **Distributed Artifact Version Identity:** The version embedded in any distributed artifact (APK, binary, package) is a manifest of the canonical version and **MUST** match it.
  - **Single stamp:** Every distributed artifact **MUST** carry exactly the canonical version of the commit it was built from — the version calculated by the Maestro (cccp) and recorded in the `VERSION` file on `main` at that commit. There is no second version: neither the index's, nor the storefront's, nor the one embedded in the app **MAY** diverge from it.
  - **Derived, monotonic `versionCode`:** On platforms with a numeric version code (Android), the `versionCode` **MUST** derive from the canonical version through a formula that is monotonic over **the package's entire publication history**: the `versionCode` is the **total count of commits on `main`** since the repository's beginning. The counter **never resets** — not on a stable tag, not on a release-line change — and is never reused. **Transition:** a package that already published codes under another formula (the `dev` counter, a date formula) may hold a historical code higher than the count at adoption; in that case, the first publication under this formula **requires a manual reinstall** on the affected devices, exactly once. Compensating the transition with an offset, an adjustment constant, or a per-package exception is **forbidden**: the formula is absolute.
  - **Version is identity, not a label:** Republishing different content under the same version is forbidden. If the content changed, the version **MUST** change — no exceptions, not even for a small fix.
  - **Pipeline check (fail-fast, §2.3):** The CI of each repository that distributes an artifact **MUST** check the artifact's stamp against the commit's `VERSION` and **MUST** fail on divergence: version desynchronization is a pipeline error, never a production surprise. The check **bars publication**: an artifact whose version diverges from the commit's canonical version, or a commit whose `VERSION` lags the version calculated by the Maestro, **does not publish** — the publication job **MUST** fail before upload, with its own code and a loud diagnostic.
  - **Canonical bump — the actor is the repository's own pipeline:** after a merge into the protected `main`, the repo pipeline's bump job calculates the version through the Maestro (cccp) and delivers the commit via a short `chore/version-bump-<NNN>` branch + a ticketless PR (Clause 7 exception, §5.1), with the forge's native auto-merge pinned to the exact head and green CI. **Forbidden**: direct push with a whitelist or bypass created for this purpose, and any external actor (CD/Kombinat) holding write credentials on the source tree.
  - **Anti-loop without manual `[skip ci]`:** the bump merge triggers the pipeline normally; what prevents a new bump is the job's guard on the `chore(version):` HEAD. Publication and CD run on the already-bumped `main`, with no manual dispatch.
  - **`ERR_BUMP_PUSH`:** any refusal or failure in delivering the bump (push, PR creation, auto-merge, incapable credential) **MUST** fail the pipeline with the code `ERR_BUMP_PUSH`, naming the repository, the expected version, the stage that refused, and a pointer to this clause (§2.3, loud fail-fast). A silent failure, or carrying on without the bump, is a violation of this standard.
  *(Evidence: lauda#233 and lauda#236 — the bump chain proven live (the job opens the bump PR, the merge happens on the forge, and `VERSION` on `main` advances); Lauda with `VERSION` frozen at `0.6.0-dev.262` and a new APK republished under the same version while the installed app displayed `dev.267`; quati#31 and tatupeba#36 with the same orphaned-bump symptom.)*

### 4.2 `CHANGELOG.md` File
* The repository **MUST** maintain a human-readable changelog following [Keep a Changelog](https://keepachangelog.com/).
* Categories: `Added`, `Changed`, `Deprecated`, `Removed`, `Fixed`, `Security`.

---

## 5. Development Cycle (DD-TDD)

The workflow in GOST repositories **MUST** follow a strict **Documentation-Driven & Test-Driven Development (DD-TDD)** cycle divided into 9 sequential, indivisible phases, governed by strict ticket traceability and branch isolation.

### 5.1 Stone Clauses of the Cycle
1. **Inviolability of the 9 Phases:** All 9 stages **MUST** be executed in strict sequence for any modification (features, bugfixes, refactorings, or chore/maintenance). Skipping, reordering, or batching stages is strictly forbidden.
2. **Zero Code Without Ticket and Prior Spec/Contract:** **NO PRODUCTION CODE MAY BE MODIFIED WITHOUT AN OPEN TICKET AND PRIOR WRITTEN SPECIFICATION/CONTRACT DOCUMENTATION**.
3. **Strict Isolation of the Documentation Phase:** During the documentation/spec phase (Phase 3), touching production code is **STRICTLY PROHIBITED**. Only contracts, interface signatures, type definitions, schemas, and architectural docs are permitted.
4. **Strict Commit Traceability and Canonical Closing Tag:**
   - Every task **MUST** originate from a formal issue in the tracker before any code changes.
   - Intermediate commits **MUST** include ticket reference as `(ref #<id>)`.
   - The final closing commit in Phase 9 **MUST** strictly contain the canonical tag `(closes #<id>)` (lowercase, parenthesized with hash and issue number) to formally settle the ticket. Synonyms and unparenthesized tags are strictly rejected.
   - **Mandatory Merge Gate at the Forge:** A branch **MUST NOT** be merged into the base branch (`main`/`develop`) — merge being an exclusive act of the forge (Clause 9) — if the branch lacks the closing commit bearing the canonical `(closes #<id>)` tag matching the branch ticket ID.
   - Commit hooks (`commit-msg`) and CI/CD **MUST** reject commits lacking explicit ticket references.
5. **No Direct Commits to Base Branch:** Direct commits to `main` or `develop` are strictly **FORBIDDEN**. All work resides on dedicated ticket branches until approved.
   - **Delimited Exception (no ticket):** Commits of types `chore`, `ci`, and `build` **MAY** be made without a ticket, provided they cumulatively meet the conditions: (a) it is a small correction; and (b) it involves no product code — only configuration, documentation, CI, or build files. The delivery route depends on the branch protection of `main`:
     - **No branch protection on `main`** (or a push whitelist admitting the author): the commit **MAY** be made directly to `main`, without a branch.
     - **Branch protection on `main` without a push whitelist:** the direct commit is refused by the forge, and the exception **MUST** be delivered through a short `chore/<desc>` branch and a pull request **without a ticket**, merged exclusively through the forge (Clause 9) after green CI on the exact head, when CI exists. Circumventing the protection to preserve the direct form is forbidden — in particular, a push whitelist **MUST NOT** be created for this purpose, since the forge does not restrict pushes by commit type and the whitelist would open unrestricted direct pushes to `main`.
     Outside these conditions, `chore`, `ci`, and `build` commits follow the normal flow with ticket and branch. *(Evidence: kombinat#68 — the `docs/external/gossnab.yaml` snapshot chore, commit `191165b`, was refused on direct push to the protected `main` and landed via short branch + ticketless PR + forge merge.)*
6. **CCCP Ticket Management Authority:** All issue lifecycle operations (creation, consultation, Divan triage, and closure) **MUST** be performed exclusively via the official `cccp` CLI (`cccp ticket`, `cccp divan`). Manipulating issues directly via ad-hoc third-party tooling (`tea`, `gh`, `glab`) or manual web UI actions is strictly **PROHIBITED**.
7. **Strict Ticket Atomicity:** Every delivery ticket (`feat`, `fix`, `refactor`, `test`, `docs`, `chore`) MUST be atomic, addressing exactly one indivisible feature, bugfix, refactoring, or normative scope. Bundling disparate concerns under the same ticket ID is prohibited.
8. **Macro Tickets (Aggregators and Epics) and Prohibition of Direct Commits:** The formal definitions of the types are in §5.7; this clause governs the macro ticket regime.
   - **Nature:** Macro tickets are reserved exclusively for high-level planning, broad architecture specifications, or grouping multiple dependent tickets (aggregator), or for undertakings with their own CI and deployment (epic).
   - **Prohibition of Direct Commits:** Opening direct work branches or committing DD-TDD phases referencing a macro ticket ID (`ref #<macro>` or `closes #<macro>`) is strictly **FORBIDDEN**. The git history remains 100% atomic and linked solely to delivery subtickets.
   - **Mandatory Body Anatomy:** Every macro ticket **MUST** contain: (a) **objective** — the outcome the macro delivers; (b) **boundaries** — what the macro explicitly is **not** and does not cover; (c) **living list of subtickets** — each member with its state, updated whenever a member is opened or closed; and (d) **the macro's done criterion** — the objective closing condition.
   - **Lifecycle:** (a) **opening** with the complete anatomy; (b) **mandatory decomposition before any code** — in a plan with more than one delivery, all of the plan's tickets are created on the forge before the first line of code (Golden Rule); (c) **scope review** recorded in a comment whenever understanding changes, with the living list updated in the same act; and (d) **tracker-only closure**, only after all linked subtickets are concluded and closed, with a consolidated audit report in the closing comment and zero code commits attached.
   - **New Subticket Midway:** A need discovered during execution **never enters ad-hoc**: it returns to decomposition — it is created as a secondary ticket, enters the macro's living list, and only then is worked on, in its own cycle.
   - **Epics — Own CI and Deployment:** An epic passes CI like any delivery and has its own deployment strategy, on a channel separate from stable (**alpha channel**): the `epic/<slug>` branch publishes exclusively to the alpha channel and never promotes an artifact to the stable channel. Promotion to stable happens only when the epic closes, by integrating the branch into `main`.
   - **Secondary Tickets (Subtickets):** A secondary ticket's body **MUST** declare its parent as `Parent: #<id>` and keep a cross-reference with the macro's living list. The secondary ticket keeps full atomicity and goes through the complete DD-TDD cycle; its closing report (ph9) **feeds** the macro's consolidated report, which references it at closure.
9. **Forge-Exclusive Merge:** Integrating a branch into `main` (merge) is an **exclusive act of the forge**, executed through the forge's button or API. No cycle tool integrates a branch by local push: the Maestro's merge subcommand is **refused**, with a message pointing to the forge — a local merge by push leaves the forge state incoherent (the PR shows as open/unmerged with the content already on `main`), whereas merging through the forge keeps state, mandatory CI gates, and webhooks coherent in a single place. The Maestro keeps, unchanged: branch opening, phase commits, work branch push, ph9 closure with the report in the branch commit, and release/tag.
   - **Boundary with Clause 5:** In repositories without branch protection, the commits authorized directly on `main` by the delimited exception (`chore`/`ci`/`build`, no code, no ticket) are **commits, not merges**. In repositories with branch protection and no push whitelist, the same exception is delivered through a ticketless PR whose merge is an act of this clause — the delivery route changes, not the nature of the exception, which remains ticketless and phaseless.

#### 5.2 Branch Strategy and Local-First Governance
* Work branches: `feat/<id>-<slug>`, `fix/<id>-<slug>`, `docs/<id>-<slug>`, `refactor/<id>-<slug>`, `test/<id>-<slug>`, `chore/<id>-<slug>`.
* **Local-First Branch Governance:** Dedicated ticket branches reside and are developed strictly in the **local** environment. Pushing work branches (`feat/*`, `fix/*`, etc.) to the remote forge is strictly **PROHIBITED**.
* **Taxative Exception for Multidev Collaboration:** Pushing a work branch to the remote forge is permitted **only and exclusively upon express, taxative instruction**, justified by the necessity of concurrent multi-developer collaboration on the same branch. Outside of this explicit request, pushing work branches is considered an anti-pattern.
* The 9-phase DD-TDD cycle occurs locally up to the closing commit; branch integration (merge) is an **exclusive act of the forge** (button/API), never a local push. The forge holds the resulting `main`, the semantic tags, and the ephemeral deploy branch `pages`.
* **Persistent Branch Lifecycle:** A persistent branch is never created or removed ad-hoc: creation and removal are always bound to a ticket and executed by the Maestro.
  - `main`: born at the repository's genesis (Day Zero rite); never dies; created by the Forge Authority (`gossnab new`).
  - `pages`: born at the first static site publication, when one exists; dies when the site is deactivated; created by the Maestro through the publication pipeline.
  - `v<MAJOR>` / `release/v<MAJOR>.x`: born when `main` advances to the next major version and the previous one stays alive under maintenance; dies when the version leaves support; created via ticket (reclassification or version maintenance), by the Maestro. Each version branch carries its own version line: its releases are tagged on the branch itself (`v<MAJOR>.x.y`), and the normative cascade applies per line — each line follows its version's `UPGRADE.md`.
  - `epic/<slug>`: born when the epic opens; dies when the epic closes — integrated into `main`, alpha deployment ended, and the branch removed from the remote; created via the epic's ticket, by the Maestro.
  - *Informative example of a legitimate permanent branch:* a project whose `main` is on v2 keeps v1 — still in use and receiving fixes — on the permanent branch `release/v1.x`; v1 maintenance tickets reference that branch and integrate only into it, without touching the v2 line.

### 5.3 The 9 Canonical Stages of DD-TDD and Commit Matrix
```text
[1. Ticket] 
    └──> [2. New Branch] 
            └──> [3. Doc / Spec Contract] 
                    └──> [4. Red: Failing Test] 
                            └──> [5. Green: Implement] 
                                    └──> [6. Refactor to Excellence] 
                                            └──> [7. Mutation Test & Fortify] 
                                                    └──> [8. Quality Gate & Local Audit] 
                                                            └──> [9. Finish Docs & Close]
```

#### Canonical Commit Matrix per Phase

| Phase | Phase Name | Commit Generation | Canonical Format & Convention |
|:---:|---|:---:|---|
| **1** | **Ticket / Issue** | ❌ **PROHIBITED** | *Zero repository commits (tracker operation).* |
| **2** | **New Branch** | ❌ **NO** | *Zero commits (local branch creation only).* |
| **3** | **Doc / Spec Contract** | ✅ **MANDATORY** | `docs: specify <behavior> (ref #<id>)` *(zero production code).* |
| **4** | **Red: Failing Test** | ✅ **MANDATORY** | `test: add failing test for <requirement> (ref #<id>)` *(verified failure).* |
| **5** | **Green: Implement** | ✅ **MANDATORY** | `feat: implement <feature> (ref #<id>)` or `fix: resolve <bug> (ref #<id>)`. |
| **6** | **Refactor to Excellence** | 🟡 **CONDITIONAL / MANDATORY** | `refactor: polish and optimize <scope> (ref #<id>)` *(if refactored).* |
| **7** | **Mutation Test & Fortify** | 🔴 **MANDATORY** for `fix` and domain code; 🟡 **CONDITIONAL** otherwise / ATOMIC DUAL | `test: eliminate surviving mutants in <scope> (ref #<id>)` *(tests first)*;<br>`refactor: eliminate dead code and redundant logic in <scope> (ref #<id>)` *(code second)*. |
| **8** | **Quality Gate & Local Audit** | ⚠️ **CONDITIONAL / RARE** | `fix: lint and formatting hygiene (ref #<id>)` *(if adjustments required).* |
| **9** | **Finish Docs & Close** | ✅ **MANDATORY** | `docs: finalize changelog and docs (closes #<id>)` *(or final commit with closes).* |

1. **Phase 1: Ticket / Issue (Planning & Scope):** Open formal issue specifying context, expected behavior, and acceptance criteria. No code changes.
2. **Phase 2: New Branch (Strict Isolation):** Create dedicated branch `<type>/<id>-<slug>` from base branch.
3. **Phase 3: Doc / Spec Contract (Design Prior to Code):** Write specs, API contracts, schemas, and markdown docs on branch. **Zero production code edits allowed.** Commit: `docs: specify <behavior> (ref #<id>)`.
4. **Phase 4: Red - Failing Test (Proof of Defect/Requirement):** Write automated unit/functional test exercising contract. Test **MUST fail**. Commit: `test: add failing test for <requirement> (ref #<id>)`. **Mechanical Gate — Proof of Red:** the new test **MUST** be executed against the code prior to the change and **MUST** fail (proven, recorded red). Without the proof of red, the cycle **does not advance** to Phase 5. The proof is executed locally by the Maestro at the Phase 4 commit and repeated in the CI pipeline. A test without assertions produces no valid red: it counts neither toward the proof of red nor toward coverage.
5. **Phase 5: Green - Implement / Fix (Minimal Solution):** Implement minimal production code required to make tests pass. Commit: `feat: implement <feature> (ref #<id>)` or `fix: resolve <bug> (ref #<id>)`.
6. **Phase 6: Refactor to Excellence (Code Hygiene):** Polish production code and tests for readability, idiomatic style, and zero warnings. Tests remain 100% green. Commit: `refactor: polish and optimize <scope> (ref #<id>)`.
7. **Phase 7: Mutation Test & Fortify (Dual Atomic Commits and Order):** Run mutation testing.
   - **Case A (Weak Assertions / Missing Edge Cases):** Update **tests only** with stricter assertions: `test: eliminate surviving mutants in <scope> (ref #<id>)`.
   - **Case B (Dead Code / Redundant Logic Revealed):** Simplify **production code**: `refactor: eliminate dead code and redundant logic in <scope> (ref #<id>)`.
   - **Mandatory Order:** When both apply, **tests must be strengthened and committed first**, followed immediately by production code refactoring.
8. **Phase 8: Quality Gate & Local Audit (Local Verification):** Execute linters at `-D warnings` (Zero Warnings), deterministic formatting (`fmt`), type-checking, and verify coverage floor ≥ 90% (target 100%).
9. **Phase 9: Finish Docs & Close Ticket (Consolidation):** Update user docs (`./site`, `README.md`), finalize `CHANGELOG.md`, and create final closing commit with canonical tag: `docs: finalize changelog and docs (closes #<id>)`.

### 5.4 Handling Specific Task Types
* **Bugfixes (`fix`):** Phase 3 specifies broken contract vs expected behavior; Phase 4 is the regression test reproducing bug.
* **Refactoring (`refactor`):** Phase 3 specifies invariants; Phase 4 adds tests covering previously untested edge cases to safeguard invariants.
* **Pure Documentation (`docs`):** Code phases (4–7) are marked `N/A`, but branch isolation, intermediate `(ref #<id>)`, and final `(closes #<id>)` remain mandatory.

### 5.5 Definition of Done (DoD)
A ticket is closed via `(closes #<id>)` only when:
- [ ] Ticket opened prior to coding (Phase 1).
- [ ] Dedicated branch created (Phase 2).
- [ ] Contract/spec documented before code (Phase 3).
- [ ] Failing test committed prior to implementation (Phase 4).
- [ ] Functional code implemented and all tests passing (Phase 5).
- [ ] Refactored for clean code and zero warnings (Phase 6).
- [ ] No surviving critical mutants from mutation testing (Phase 7).
- [ ] Local quality gates passed: coverage ≥ 90%, zero warnings, deterministic format (Phase 8).
- [ ] User documentation, `README.md`, and `CHANGELOG.md` updated (Phase 9).
- [ ] CI/CD pipeline 100% green.

### 5.6 AI Agent Operational Dispatch Protocol
When collaborating with AI agents, interactions **MUST** use deterministic operational commands:
* **`DCPD` (Do, Commit, Push, Deploy):** Full end-to-end authorization: implements, tests, commits with `(closes #N)`, merges via the forge (button/API — merge is an exclusive act of the forge), closes ticket, and deploys from the forge-held `main`.
* **`DCP` (Do, Commit, Push):** Implements, tests, commits, and pushes **strictly upon taxative instruction for multidev collaboration**, keeping branch and PR open on forge.
* **`PLAN` (Plan & Propose):** Diagnostic research and formal proposal without modifying files or committing.
* **`TDD` (Ticket, Branch, Doc, Red, Green, Refactor, Mutate, Gate, Close):** Strict sequential execution of the **9 canonical DD-TDD stages**: branch creation, pre-code spec (**zero code changes in doc phase**), failing test, implementation, refactoring, mutation tests, quality gate audit, and closing commit.
* **`AUDIT` (Audit & Check):** Passive repository audit (linters, coverage, mutation, dependency security, dead links) without code changes.
* **`FIX` (Fix & Clean):** Targeted cleanup of linter warnings, mutants, and formatting without altering domain logic.
* **`RELEASE` (Release & Tag):** Changelog consolidation, SemVer bump via `cccp release`, and tag publication.

### 5.7 Formal Taxonomy of Tickets

The tickets that govern the DD-TDD cycle are formally classified into the categories below. This section is the canonical definition of ticket types; any other section of this standard that uses the terms defined here refers to this taxonomy.

1. **Atomic Ticket:** The normal unit of work. An atomic ticket covers exactly one indivisible requirement and goes through a single complete DD-TDD cycle (Phases 1 to 9), in accordance with Clause 8 of §5.1. It is the only ticket type that receives work branches and phase commits.
2. **Aggregator Ticket:** A planning ticket that brings together **3 (three) or more mutually dependent tickets**. The trigger is mechanical and mandatory: once 3 or more dependent tickets exist, an aggregator ticket **MUST** be opened — it is not a recommendation. The aggregator ticket keeps a **living list** of its member tickets, with the current state of each, and follows the macro ticket regime of Clause 9 of §5.1: it receives no direct branches or commits, and it is closed exclusively through the tracker, after all members are concluded.
3. **Secondary Ticket (Subticket):** A ticket that is a child of an aggregator ticket or of an epic. A secondary ticket **never exists on its own**: opening it requires an explicit reference to the parent ticket, and its scope is a delimited fraction of the parent's scope. As a delivery ticket, the secondary ticket is itself atomic and goes through the complete DD-TDD cycle.
4. **Epic:** A large-scale undertaking that, in addition to grouping tickets, has **its own CI pipeline** and **its own deployment strategy**. An epic is not a larger aggregator ticket: what distinguishes it is the independent delivery infrastructure. Epics may operate with a persistent integration branch `epic/<slug>` (§5.2) and are decomposed into atomic or secondary tickets, never into direct commits.
5. **Permanent Branch:** A form of governance for a living version: a major version remains under active, separate development on a persistent branch (`v<MAJOR>` or `release/v<MAJOR>.x`, §5.2), while `main` advances on the following version. Maintenance tickets for that version reference the permanent branch and follow the normal cycle, with integration restricted to the version's branch.

### 5.8 Day Zero: Criteria and Normative Order for Creating a New Repository

Creating a new repository is a normative act, not improvisation: it follows criteria of merit, a fixed order of steps, and a minimum inauguration content. The corresponding strategic rite lives in the strategic layer (GOSPLAN, §4); tool details live in the contracts of the Maestro and of the Forge Authority (§6).

1. **Criteria for Its Own Repository:** A project earns its own repository when it cumulatively: (a) is a software unit with **its own lifecycle, versioning, and delivery** (application, library, service, tool, or normative profile); (b) has a **delimited responsibility boundary** — one repository answers for one responsibility, with no overlap with an existing repository (canonical uniqueness, §2.4); and (c) is **classifiable under a size archetype** (§2.6). It does **not** earn its own repository: a module or package that lives inside an existing product with no cycle of its own; a disposable experiment with no expected lifetime (it stays as a branch or folder until it proves it has a life); and a duplication of responsibility already covered by another repository.
2. **Normative Order (3 steps, no inversion):** (1) create the repository **on the forge**; (2) open the **inauguration ticket** — by default ticket **#1** — with the application's description; (3) run **`gossnab new`**, which performs the `init` and executes `cccp start 1` **before writing the first file**. No file is born before the ticket or before the cycle starts.
3. **Execution by `gossnab new`:** The rite is executed by `gossnab new`, with **mandatory** parameters: repository name, forge, and standard/profile. **Before any action**, it **verifies that the inauguration ticket already exists** on the forge (by default, #1); if it does not exist, it **aborts without creating anything**. Optional parameter: the inauguration ticket number, when it is not #1 (the case of a specification or tickets created beforehand) — in that case, `gossnab new` uses the given number and checks that the ticket exists and is **open**.
4. **Minimum Content of the Inauguration Ticket:** Ticket #1 **MUST** contain: (a) the **application's description** — what it is, whom it is for, and what it is **not**; (b) the **declared size archetype** (Yoju, Honju, or Daikaju, §2.6), already classified at inauguration; and (c) the **intended license**, under the licensing policy (§3).
5. **Verifiability of the Rite:** Compliance can be checked item by item on any newly created repository: the repository exists on the forge → the inauguration ticket exists with description, archetype, and license → the first cycle opened is the inauguration ticket's and predates the first file. A deviation in any item is non-compliance with the rite, not a legitimate variation.

---

## 6. Testing Strategy and Quality

1. **Mandatory Test Taxonomy:** Unit Tests (in-memory, instant), Functional Tests, Integration Tests, End-to-End Tests (headless via Playwright).
2. **Coverage Floor:** Minimum **90%** global coverage; CI blocks regressions. Target **100%** on core domain.
3. **Assertionless Tests:** A test without a verifiable assertion counts neither toward coverage nor toward the Phase 4 proof of red.
4. **Mutation Testing:** Verification of assertion quality via synthetic fault injection.
5. **Hermeticity:** Complete network isolation for unit/integration suites; zero dependencies on external services.

---

## 7. Static Analysis & Zero Warnings

1. **Zero Warnings Policy:** Linters and compilers treated with fatal severity (`-D warnings`). Warnings break CI.
2. **Anti-Bloat:** Minimal third-party dependencies. Continuous dependency vulnerability audits.
3. **Deterministic Formatting:** Enforced formatting tools (`rustfmt`, `pint`, `shfmt`, `biome/prettier`).
4. **Universal Editor Hygiene:** `.editorconfig` enforcing UTF-8, LF, and trailing whitespace trimming.

---

## 8. Public Showcase and Web Documentation (`site/`)

1. Public documentation deployed from `./site` with HTTP security headers (`_headers`).
2. Segregation: `./site` contains static documentation only; dynamic backends are accessed privately via WireGuard/Tailscale or authenticated tunnels.
3. Resilient mobile pattern: Idempotent requests (`client_id`), decoupled queues, and indestructible short polling.
4. **Canonical Two-Line Footer:** All public documentation sites (`./site`) and interfaces **MUST** display the canonical two-line footer:
   - **Line 1 (Identity Assertion):** `Proudly produced by a [Latin American travesti](https://travesti.2lp.in/<lang>/) 🏳️‍⚧️ :)` (the term *travesti* remains untranslated in all languages).
   - **Line 2 (Metadata & Licensing):** `{App} v{Version} • by [Lumen Pink](https://lumen.pink) • {Country} 🇧🇷 • [{License}](LICENSE)`

---

## 9. CI/CD Pipeline

1. **Strict Job Separation & Pipeline-Only Builds:** Jobs for `test` (lint, unit tests, coverage, static analysis) are separated from `deploy-*` jobs. All final distribution binaries, release packages, and production artifacts **MUST** be compiled exclusively within hermetic CI/CD pipeline runners. Heavy local release builds (`cargo build --release`, cross-compilation) are **STRICTLY PROHIBITED** on the developer workstation.
2. **Lightweight Pre-Push Gate & Pre-Tag Act Gate:** The git `pre-push` hook **MUST NOT** run heavy containerized runners (`act`). Pre-push operates as an instantaneous semantic verification gate (validating `VERSION` file synchronization, tag consistency, and commit ticket references). Containerized validation via `act` is executed exclusively as a **Pre-Tag Gate** during release tagging (`cccp tag`).
3. **Decoupled Producer-Curator Distribution & Mandatory Retention:** Distribution artifacts **MUST** follow the decoupled Producer-Curator architecture. Compiled binaries, packages, and installer bundles **MUST NOT** bloat git forge storage or releases. Producers compile artifacts, generate cryptographic integrity hashes (SHA-256), upload directly to distribution storage, and dispatch notification events. Curators audit new assets and active history, manage storage retention, and publish the catalog under a strict zero-broken-link tolerance policy. Mandatory artifact lifecycle retention and rotation policies **MUST** be enforced per distribution channel, with exact quotas defined in operational profiles.
4. **Deploy Branch Hygiene (Stateless Single-Commit Force Push):** Dedicated git deployment branches (such as `pages`) **MUST** purge previous build history via orphan worktrees (`--orphan`), pushing a single clean commit with `git push --force origin <branch>`.
5. **Normative Repositories Publish Only by Tag:** Exclusively for the 4 normative repositories (`gost`, `gosplan`, `gost-profile-kollontai`, and `gost-profile-lilya`), publication (the pipeline's `deploy-site` job) fires **only on `v*` tags**: the `push` trigger includes `tags: ['v*']` and the publication job requires `startsWith(github.ref, 'refs/tags/v')`. An ordinary push to `main` publishes **nothing** in these repositories — consumers read the standard from the published, versioned site (`versions.json` + `{version}/RULES.*`), never from `main`, so an edited snapshot must never reach production without a new version. Publication follows the Maestro's release rite (pre-tag audit, consolidated CHANGELOG, clean `VERSION`): the package version comes from the `VERSION` file, and tag and `VERSION` **MUST** match. All other repositories keep their `dev` + `stable` channels without this gate.
6. **Checks Outside, Publish at Home:** The pipeline file is canonical **per path** — a single file per path: `.forgejo/workflows/ci.yml` (the home forge's pipeline) and/or `.github/workflows/ci.yml` (checks on the mirror). The `.github` file is **checks-only** (`fmt`, `clippy`, tests): no secrets, no internal registry, no publication step, and it **MUST** carry the guard against duplicate triggering by the forge's fallback: `if: github.server_url == 'https://github.com'`. Publication is an act of the **home services** (Gossnab/Kombinat/`cccp release`), never of a workflow job: the `dev` version is published by Kombinat under Gossnab dispatch, triggered by the green-checks webhook from the mirror; compiled artifacts follow their own layer; container images publish straight to GHCR and home destinations only pull them at deploy time. External checks read the home registry's public packages **anonymously**, without a token. Hermeticity holds on both paths: no downloads or installs at runtime; missing tools are fixed in the runner image, never with an install step in the workflow.
7. **Dual Crate Publication (Home Registry × crates.io):** The old "local registry only" rule for crates is **revoked**. Development versions (`-dev.N`, generated automatically by the Maestro) publish **only** to the home Cargo registry (Gambi) — the internal bus of the dependency cascade (`registry = "gambi"` in code), publicly readable anonymously. crates.io receives **only stable versions, published from a tag** through the release rite; there is **no manual beta channel** in any registry (no hand-published `-beta.N`). The `dev` publisher is **Kombinat**, under Gossnab dispatch (green-checks webhook; validated repo and SHA; `cargo publish --no-verify` from the exact tested commit); external CI publishes nothing and no home write credential lives outside home. **Internal × public criterion:** crates.io receives crates that are **public by design** (libraries or tools meant for consumers outside the factory, with no dependence on internal infrastructure); internal support crates, third-party forks, and crates embedding internal addresses or credentials stay **only** in the home registry. **Release guards:** the release rite **refuses** to publish a Rust application with a `dev` dependency (stabilize it first, in the cascade's topological order), and the manifest rewrite for crates.io happens **only in the release artifact copy**, never on `main`. **Cascade without local verification:** dependency bumps are gated by the bump PR's CI on the mirror — no local `cargo check` — and merge (an exclusive act of the forge) requires the green read from the run. **Decommissioning of `crates.2lp.in`:** mandatory order — first migrate all consumers to the new source (home registry), only then shut the old registry down. When speaking of publishing a crate, the registry **MUST** always be named explicitly.
8. **Public Naming Convention on crates.io:** Tools of the GOST ecosystem publish on crates.io with the `gost-` prefix in the package's public name: `gost-cccp`, `gost-gossnab`, `gost-lunokhod`, `gost-kombinat` (verified available on crates.io on 2026-12-15) — the prefix is availability (the bare name `cccp` has belonged to a third party since 2018) and ecosystem identity, not decoration. Products outside the normative toolchain use their own product name; when the bare name is taken or ambiguous, a descriptive suffix is used — canonical case: the Fuxico CLI publishes as `fuxico-cli`. The convention renames **only the package** (the `name` field in `Cargo.toml`); the **binary keeps its original name**, declared explicitly via `[[bin]]` — no binary is ever renamed because of this convention. The convention applies only to the public name on crates.io; in the home registry and internal use, names remain **unprefixed**.
9. **Public Packages and CI Images:** The home registry's packages are **public**: any consumer reads them **anonymously, without a token** — including external checks and the dependency cascade. The "read:package token as a secret" design element is **retired**: no normative text or derived design prescribes a token for reading packages or images. Public means **read** access; writing remains a credentialed act of the home services. Container images are no longer published to the local registry: the CI image family (`gost-ci`) publishes to **GHCR** (decided 2026-12-15; Docker Hub discarded over its anonymous pull limits), workflow image references point to GHCR, and home destinations only **pull** the ready image at deploy time.
10. **Compiled Artifacts Layer:** Crates are **source**; a compiled artifact is a **separate layer** with its own flow. The artifact is compiled by the external CI (GitHub Actions) **in the same workflow and commit as the checks** — an artifact is only born from a commit with green checks. It is attached to a **release on GitHub itself** — the stable version on the tag; the `dev` channel on a **rolling prerelease** — published by the **Actions built-in token**, scoped to that repository only: no personal credential takes part in the flow. A public release is a public, unauthenticated download: **Kombinat** fetches the artifact from the release and redistributes it to the home destinations declared in the delivery manifest. Canonical inventory: La Craia's APK → Banca → the Pratilera index (with a continuous `dev` channel from `main`); lunokhod's C-ABI library (`.so`) and the tools' binaries → Banca; container images → **straight to GHCR**, outside this ride, with home destinations only pulling at deploy time; site packages → home registry via Gossnab, their own flow, **outside** this layer. **Mandatory distinction:** **delivery compilation** (this item) is not **verification compilation** of the dependency cascade — which is the bump PR's CI, with no local `cargo check`.

---

## 10. Internationalization (Intl Matrix)

1. Canonical 10 languages: `en`, `pt`, `es`, `fr`, `de`, `it`, `ru`, `zh`, `ja`, `ar`.
2. Full parity across app interfaces and public documentation.
3. Bidirectional (RTL) support mandatory for Arabic (`ar`).
4. Primary language declared in `.cccprc` serves as runtime fallback.

---

## 11. Social Cards & 4:3 Safe Zone (KokoroSim Standard)

1. Banner dimensions: exactly 1200x630 px.
2. Central 4:3 safe zone (720px - 840px width) immune to 1:1 mobile crops.
3. Strict character limits for `og:title` (50-65) and `og:description` (120-155).

---

## 12. Pragmatic Domain Architecture & SOLID (DIP)

1. **Ports & Adapters (DIP):** Core domain never depends on I/O, databases, or web frameworks. Dependencies point inward.
2. **In-Memory Fakes:** Unit tests run in microseconds using lightweight in-memory fake adapters instead of brittle mocking frameworks.
3. **Parse, Don't Validate:** Strict boundary validation. Core operates on reliable primitives, rejecting empty anemic Value Objects.
4. **Native Enums for State:** Finite state machines represented via native enums with exhaustive matching.
5. **Gradation Principle:** Simplicity for single-purpose CLI utilities vs full hexagonal separation for complex services.

---

## 13. System Standards, 12-Factor & OCI Containers

1. **XDG Base Directory:** Enforced `$XDG_CONFIG_HOME`, `$XDG_DATA_HOME`, `$XDG_STATE_HOME`, `$XDG_CACHE_HOME`, and `$XDG_RUNTIME_DIR` with strict fallbacks. No dotfiles loose in `$HOME`.
2. **Configuration Precedence:** Flags > Environment Variables > Local `.env` > Repo Config > User XDG > `/etc` > Defaults. Flat `KEY="value"` POSIX-compatible format.
3. **Universal 12-Factor:** Applied to services, daemons, and CLIs alike.
4. **Unix Streams & NO_COLOR:** Pure `stdout` for pipeable data, `stderr` for logs/warnings. Automatic TTY detection and `NO_COLOR` compliance.
5. **Modern Networking:** Deprecation of SSLv2/v3 and TLS < 1.2. Priority: QUIC/HTTP3 > HTTP/2 TLS 1.3 > HTTP/1.1. UNIX Domain Sockets for local IPC.
6. **OCI/Docker Standards:** Multi-stage builds, non-root execution (`USER 1000:1000`), no `:latest` tags, mandatory `.dockerignore`, and standard `compose.yaml`.
7. **Single-User Auth:** `Authorization: Bearer <key>`, secret loading via env or `_FILE`, and constant-time comparison against timing attacks.

---

## 14. Implementation Profiles

Infrastructure and provider choices are decoupled into external profile documents (referenced via `.gost/profile.toml`).

### 14.1 Cascading Profile Inheritance (`inherits_from`)
Derived profiles support cascading inheritance to reuse organizational defaults while specifying author- or project-level specializations:
1. **Parent Declaration:** Declared via versioned `inherits_from.base_url` in profile metadata frontmatter (e.g., `base_url: "https://kollontai.2lp.in/2.3.0/"`).
2. **Deep Override Precedence:** All directives from the parent are inherited; any section or field defined in the child has deterministic precedence (*deep override*).
3. **Leaf Resolution:** Projects declare only the leaf profile base URL and pinned version in `.gost/profile.toml`; tooling recursively resolves parent profiles.

### 14.2 Audited Waiver Mechanism
A waiver is this standard's **individual** exception mechanism: it waives a rule for a concrete case, by a decision recorded in a ticket. It is a deliberate cognitive brake — its function is to make the waiver a conscious, auditable decision, never a silent shortcut. It is not to be confused with the **general** exceptions written into the standard itself (e.g., §5.1, Clause 5's exception in this edition), which apply to all qualifying cases without a specific ticket.
* **Forms of Record:** A `custom_rules.json` file, declaring `rule_id`, `reason` ($\ge 20$ characters), and the ID of the ticket that approved the waiver; or an inline directive `gost-ignore: <RULE_ID> (ticket #<id> - <reason>)`.
* **Validity Condition:** A waiver is valid only if it carries the **reference to the ticket that approved the waiver**, together with the **reason**. Reference and reason are constitutive of the waiver, not an accessory formality.
* **A Waiver Without a Reference Is Nonexistent:** A waiver lacking the ticket reference (or the reason) **produces no effect whatsoever**: it is treated as nonexistent, and the original rule applies in full to the case.
* **AI Agent Prohibition Clause:** An AI agent is **strictly forbidden from creating or editing a waiver**, in any form of record. The waiver is a deliberate human act; an agent may point out the need for one, never formalize it.

**Example of a valid waiver:**
```text
gost-ignore: GOST-24 (ticket #123 - fixture binary generated at build time and removed before release)
```
**Example of an invalid (nonexistent) waiver:**
```text
gost-ignore: GOST-24
```
Without a ticket reference and a reason, the directive above produces no effect: rule `GOST-24` applies in full.

---

## 15. Layered Severity Guideline

Every rule declared in any layer of the normative hierarchy carries a severity, which expresses the **blast radius** of the violation — not the aesthetic preference of its author. This guideline is the canonical classification; derived profiles inherit it and derive from it.

1. **Severity `error` (blocking):** Reserved for the **structural**: integrity of the DD-TDD cycle and traceability, repository anatomy and canonical metadata, security, and contracts between layers and consumers. Violating an `error` rule is an immediate hard fail in the scope where the rule is evaluated (fail-fast).
2. **Severity `warn` (non-blocking):** Rules of **form and aesthetics** — document presentation, style conventions, and non-structural hygiene. A violation produces a recorded warning and **does not block** commits, the cycle, or publication.
3. **Classification Criteria:** A rule is classified as `error` when its violation: (a) breaks the DD-TDD cycle or ticket/phase traceability; (b) violates the minimal anatomy or canonical metadata; (c) exposes a security risk; or (d) breaks a contract with another layer or consumer. Meeting none of these criteria, the rule is `warn`.
4. **Promotion Rite from `warn` to Blocking:** `warn` rules are promoted to blocking **exclusively in periodic audit**, executed in the `git-history` and `post-build` scopes — never as a gate on every commit. In the periodic audit, accumulated `warn` violations are treated as nonconformity to be remedied before the audited period is closed.
5. **Inheritance by Derived Layers:** The strategic, tactical, and operational layers declare their rule catalogs under this guideline and classify their own rules by the same criteria. No derived layer may **downgrade** the severity of a rule inherited from a higher layer.
