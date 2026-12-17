<!--
GENERATED FILE. DO NOT EDIT MANUALLY.
Sources:
- project/project-state.yaml
- project/repo-status.yaml
Regenerate with: ./scripts/project-docs generate
-->


# Nested Roadmap

This view is generated from `project/project-state.yaml` and preserves the roadmap hierarchy, sequencing, and evidence references.

## What Can Be Worked On Next

### Current Capability Frontier

- Primary Capability Frontier: Process Integrity (`process_integrity`)
- Active or selected slices in the frontier: none

### Active Implementation

- Diagnose capture and establish baseline (`session_visibility_baseline`) - maturity: unspecified; status: active; selection: current; owner: Bmux

### Selected Next

- None.

### Ready Candidates

- React Smart SessionWorkModel consumer (`react_smart_session_work_model_consumer`) - maturity: ready; status: planned; selection: planned; owner: Bmux
- Milestone-to-code relationships (`milestone_to_code_relationships`) - maturity: ready; status: planned; selection: planned; owner: Provenance Engine

### Gated / Blocked Downstream Work

- Establish coherent session revisions and conditional interpretation (`session_visibility_revision_integrity`) - maturity: unspecified; status: planned; selection: planned; owner: Provenance Engine
  - Diagnose capture and establish baseline (`session_visibility_baseline`) is not dependency-satisfying
- Deliver useful session summary (`session_visibility_summary`) - maturity: unspecified; status: planned; selection: planned; owner: Provenance Engine
  - Diagnose capture and establish baseline (`session_visibility_baseline`) is not dependency-satisfying
  - Establish coherent session revisions and conditional interpretation (`session_visibility_revision_integrity`) is not dependency-satisfying
- Explain meaningful progress (`session_visibility_progress`) - maturity: unspecified; status: planned; selection: planned; owner: Provenance Engine
  - Deliver useful session summary (`session_visibility_summary`) is not dependency-satisfying
- Integrate plans and reporting (`session_visibility_plans`) - maturity: unspecified; status: planned; selection: planned; owner: Provenance Engine
  - Explain meaningful progress (`session_visibility_progress`) is not dependency-satisfying
- Make multiple sessions easy to scan (`session_visibility_scanning`) - maturity: unspecified; status: planned; selection: planned; owner: Bmux
  - Integrate plans and reporting (`session_visibility_plans`) is not dependency-satisfying
- Prove reliability and expose coordination contract (`session_visibility_reliability`) - maturity: unspecified; status: planned; selection: planned; owner: Provenance Engine
  - Make multiple sessions easy to scan (`session_visibility_scanning`) is not dependency-satisfying
- Residual App-Host Background Service Audit (`app_runtime_residual_app_host_service_audit`) - maturity: captured; status: deferred; selection: deferred; owner: Bmux
  - Architecture or product direction is captured, but the slice is not implementation-ready.
- Workspace Display File-Watcher Churn Policy (`workspace_display_file_watcher_churn_policy`) - maturity: ready; status: deferred; selection: deferred; owner: Bmux
- Local PE SQLite Multi-Writer Policy (`pe_shared_sqlite_writer_policy`) - maturity: captured; status: deferred; selection: deferred; owner: Bmux
  - Architecture or product direction is captured, but the slice is not implementation-ready.
- Historical Codex Transcript Import Startup Boundary Guard (`codex_historical_import_startup_boundary_guard`) - maturity: ready; status: deferred; selection: deferred; owner: Bmux
- Config Workspace-Launch Canonicalization (`config_workspace_launch_canonicalization`) - maturity: ready; status: deferred; selection: deferred; owner: Bmux
- Swift Package Test Determinism Burn-Down (`test_determinism_swift_package_burndown`) - maturity: ready; status: deferred; selection: deferred; owner: Bmux
- Python Socket and Tmux Compatibility Test Determinism Burn-Down (`test_determinism_python_socket_tmux_burndown`) - maturity: ready; status: deferred; selection: deferred; owner: Bmux
- UI Test Determinism Burn-Down (`test_determinism_ui_burndown`) - maturity: captured; status: deferred; selection: deferred; owner: Bmux
  - Architecture or product direction is captured, but the slice is not implementation-ready.
- Legacy Bmux-Local Provenance Caller Inventory and Retirement Plan (`legacy_bmux_provenance_caller_inventory`) - maturity: ready; status: deferred; selection: deferred; owner: Bmux
- Legacy Bmux-Local Provenance Storage Cleanup (`legacy_bmux_provenance_storage_cleanup`) - maturity: gated; status: deferred; selection: deferred; owner: Bmux
  - Legacy Bmux-Local Provenance Caller Inventory and Retirement Plan (`legacy_bmux_provenance_caller_inventory`) is not dependency-satisfying
  - Legacy Bmux-Local Provenance Caller Inventory and Retirement Plan (`legacy_bmux_provenance_caller_inventory`) has maturity ready; requires validated for gate `legacy_inventory_validated`: Cleanup must wait for an explicit caller inventory PE replacement map and rollback/data-preservation decision.
- Monorepo Migration Ledger Disposition Closure (`monorepo_migration_ledger_disposition_closure`) - maturity: ready; status: deferred; selection: deferred; owner: Bmux
- React Chat live interaction productization (`react_terminal_productization`) - maturity: captured; status: planned; selection: planned; owner: Bmux
  - Architecture or product direction is captured, but the slice is not implementation-ready.
- Clickable semantic explanation UI (`clickable_semantic_explanation_ui`) - maturity: captured; status: planned; selection: planned; owner: Bmux
  - Architecture or product direction is captured, but the slice is not implementation-ready.
- Three-view session navigation (`three_view_session_navigation`) - maturity: gated; status: planned; selection: planned; owner: Bmux
  - React Chat live interaction productization (`react_terminal_productization`) is not dependency-satisfying
  - React Chat live interaction productization (`react_terminal_productization`) has maturity captured; requires validated for gate `terminal_productized`: Three-view navigation should preserve identity across a productized Chat surface, not an unfinished live-interaction direction.
- Retrieve work relevant to an explicit task (`cross_session_task_relevance_retrieval`) - maturity: gated; status: planned; selection: planned; owner: Provenance Engine
  - Retrieve related work from the current caller (`cross_session_current_caller_retrieval`) has maturity gated; requires validated for gate `caller_retrieval_validated`: Task queries depend on verified caller scope and usable evidence navigation.
- Evaluate retrieval in ordinary agent work (`cross_session_ordinary_agent_evaluation`) - maturity: gated; status: planned; selection: planned; owner: Bmux
  - Retrieve work relevant to an explicit task (`cross_session_task_relevance_retrieval`) is not dependency-satisfying
  - Retrieve work relevant to an explicit task (`cross_session_task_relevance_retrieval`) has maturity gated; requires validated for gate `task_relevance_validated`: Live scenarios require evaluated task relevance and actionable references.
- Knowledge Compiler cross-session bridge (`knowledge_compiler_cross_session_bridge`) - maturity: gated; status: deferred; selection: deferred; owner: Provenance Engine
  - Local Knowledge Compiler (`knowledge_compiler_outcomes`) is not dependency-satisfying
  - Local Knowledge Compiler (`knowledge_compiler_outcomes`) has maturity gated; requires active for gate `compiler_implementation_available`: Cross-session outcomes cannot be promoted into durable knowledge until the Knowledge Compiler exists.
- Continuous presentation learning (`continuous_presentation_learning`) - maturity: gated; status: planned; selection: planned; owner: Provenance Engine
  - Clickable semantic explanation UI (`clickable_semantic_explanation_ui`) is not dependency-satisfying
  - Presentation language calibration corpus (`presentation_language_calibration_corpus`) is not dependency-satisfying
  - Clickable semantic explanation UI (`clickable_semantic_explanation_ui`) has maturity captured; requires validated for gate `explanation_ui_validated`: Presentation learning needs validated explanation affordances and feedback capture before wording examples are durable.
  - Presentation language calibration corpus (`presentation_language_calibration_corpus`) has maturity captured; requires validated for gate `calibration_corpus_validated`: Presentation learning needs a validated corpus before feedback changes policy.
- Presentation language calibration corpus (`presentation_language_calibration_corpus`) - maturity: captured; status: planned; selection: planned; owner: Provenance Engine
  - Architecture or product direction is captured, but the slice is not implementation-ready.
- Scoped architecture projection (`scoped_architecture_projection`) - maturity: gated; status: planned; selection: planned; owner: Provenance Engine
  - Milestone-to-code relationships (`milestone_to_code_relationships`) is not dependency-satisfying
  - Milestone-to-code relationships (`milestone_to_code_relationships`) has maturity ready; requires validated for gate `milestone_code_relationships_validated`: Scoped architecture projection should be designed against validated milestone-to-code evidence relationships.
- Milestone-to-architecture relationships (`milestone_to_architecture_relationships`) - maturity: gated; status: planned; selection: planned; owner: Provenance Engine
  - Scoped architecture projection (`scoped_architecture_projection`) is not dependency-satisfying
  - Scoped architecture projection (`scoped_architecture_projection`) has maturity gated; requires validated for gate `scoped_architecture_validated`: Milestone-to-architecture links require validated scoped architecture projections.
- Local Knowledge Compiler (`knowledge_compiler_outcomes`) - maturity: gated; status: deferred; selection: deferred; owner: Provenance Engine
  - Milestone-to-code relationships (`milestone_to_code_relationships`) is not dependency-satisfying
  - Milestone-to-architecture relationships (`milestone_to_architecture_relationships`) is not dependency-satisfying
  - Milestone-to-code relationships (`milestone_to_code_relationships`) has maturity ready; requires validated for gate `milestone_code_relationships_validated`: The compiler should consume validated milestone-to-code relationships rather than infer from branch existence.
  - Milestone-to-architecture relationships (`milestone_to_architecture_relationships`) has maturity gated; requires validated for gate `milestone_architecture_relationships_validated`: The compiler should consume validated milestone-to-architecture relationships before producing reusable knowledge.
- Validate compiled knowledge usefulness (`compiled_knowledge_validation`) - maturity: gated; status: deferred; selection: deferred; owner: Provenance Engine
  - Local Knowledge Compiler (`knowledge_compiler_outcomes`) is not dependency-satisfying
  - Local Knowledge Compiler (`knowledge_compiler_outcomes`) has maturity gated; requires active for gate `compiler_implementation_available`: Usefulness validation needs real compiler output to evaluate.
- Evidence-aware knowledge retrieval (`evidence_aware_knowledge_retrieval`) - maturity: gated; status: deferred; selection: deferred; owner: Provenance Engine
  - Validate compiled knowledge usefulness (`compiled_knowledge_validation`) is not dependency-satisfying
  - Local Knowledge Compiler (`knowledge_compiler_outcomes`) has maturity gated; requires validated for gate `compiled_knowledge_validated`: Retrieval should be designed against real useful compiled knowledge.
  - Validate compiled knowledge usefulness (`compiled_knowledge_validation`) has maturity gated; requires validated for gate `compiler_usefulness_validated`: Retrieval should wait until compiled-knowledge usefulness has been observed.
- Validate context effectiveness (`validate_context_effectiveness`) - maturity: gated; status: deferred; selection: deferred; owner: Provenance Engine
  - Evidence-aware knowledge retrieval (`evidence_aware_knowledge_retrieval`) is not dependency-satisfying
  - Evidence-aware knowledge retrieval (`evidence_aware_knowledge_retrieval`) has maturity gated; requires active for gate `retrieval_implementation_available`: Context effectiveness validation needs a retrieval implementation to measure.
- PE-backed specialist agent (`pe_backed_specialist_agent`) - maturity: gated; status: deferred; selection: deferred; owner: Provenance Engine
  - Validate context effectiveness (`validate_context_effectiveness`) is not dependency-satisfying
  - Validate context effectiveness (`validate_context_effectiveness`) has maturity gated; requires validated for gate `context_effectiveness_validated`: Specialist agents should use retrieval only after context effectiveness has been validated.
- Shared knowledge (`shared_knowledge`) - maturity: gated; status: deferred; selection: deferred; owner: Provenance Engine
  - PE-backed specialist agent (`pe_backed_specialist_agent`) is not dependency-satisfying
  - PE-backed specialist agent (`pe_backed_specialist_agent`) has maturity gated; requires validated for gate `specialist_agent_validated`: Shared knowledge should wait until PE-backed specialist-agent consumption proves the local retrieval path.
- Shared retrieval (`shared_retrieval`) - maturity: gated; status: deferred; selection: deferred; owner: Provenance Engine
  - Shared knowledge (`shared_knowledge`) is not dependency-satisfying
  - Shared knowledge (`shared_knowledge`) has maturity gated; requires validated for gate `shared_knowledge_validated`: Shared retrieval requires validated shared-knowledge storage and evidence boundaries.
- Curated training corpus (`curated_training_corpus`) - maturity: gated; status: deferred; selection: deferred; owner: Provenance Engine
  - PE-backed specialist agent (`pe_backed_specialist_agent`) is not dependency-satisfying
  - PE-backed specialist agent (`pe_backed_specialist_agent`) has maturity gated; requires validated for gate `specialist_agent_validated`: Training corpus curation should wait for validated PE-backed specialist-agent behavior and evidence selection.
- PE-trained behavior layer (`pe_trained_behavior_layer`) - maturity: gated; status: deferred; selection: deferred; owner: Provenance Engine
  - Curated training corpus (`curated_training_corpus`) is not dependency-satisfying
  - Curated training corpus (`curated_training_corpus`) has maturity gated; requires validated for gate `training_corpus_validated`: PE-trained behavior requires a validated, curated, evidence-safe corpus first.
- Organization-specific engineering intelligence (`organization_specific_engineering_intelligence`) - maturity: gated; status: deferred; selection: deferred; owner: Provenance Engine
  - Shared retrieval (`shared_retrieval`) is not dependency-satisfying
  - PE-trained behavior layer (`pe_trained_behavior_layer`) is not dependency-satisfying
  - Shared retrieval (`shared_retrieval`) has maturity gated; requires validated for gate `shared_retrieval_validated`: Organization-specific intelligence requires validated shared retrieval.
  - PE-trained behavior layer (`pe_trained_behavior_layer`) has maturity gated; requires validated for gate `trained_behavior_validated`: Organization-specific intelligence should only combine with PE-trained behavior after that layer is validated.

## Roadmap Tree

- **Bmux and Provenance Engine** (`bmux_provenance_platform`) - project; status: active; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: platform; layer: platform; execution: current / Shared; parallelism: safe
  Rationale: Canonical monorepo roadmap root for Provenance Engine-owned evidence/current-state work and bmux-owned observation/presentation work.
  - **Process Integrity** (`process_integrity`) - program; status: active; owner: Bmux; repositories: Bmux, Provenance Engine; concept: platform; layer: platform; execution: current / Bmux; parallelism: serial
    Expected contract domains: `project_truth_reconciliation`, `app_runtime_composition`, `app_host_test_isolation`, `provenance_runtime_policy`, `legacy_provenance_retirement`, `deterministic_test_burndown`, `canonical_workspace_mutations`, `monorepo_migration_ledger_closure`
    Likely conflict domains: `active_work_selection`, `app_startup_lifecycle`, `project_truth_manifest`, `generated_project_truth_docs`
    Rationale: Tracks cross-cutting process-integrity slices that define a single owner, lifecycle, validation path, and completion step for failure classes that individual feature fixes exposed but should not keep repairing locally.
    - **Project Truth Delivery Lifecycle** (`project_truth_delivery_lifecycle`) - phase; status: active; owner: Bmux; repositories: Bmux, Provenance Engine; concept: project truth; layer: cross repository workflow; execution: current / Bmux; parallelism: serial
      Depends on: `project_truth_capability_frontier_governance`
      Expected contract domains: `post_merge_delivery_reconciliation`, `github_merge_evidence`, `capability_frontier_recalculation`, `active_work_assignment_clearing`
      Expected code areas: `project/project-state.yaml`, `project/repo-status.yaml`, `project/schema/project-state.schema.json`, `tools/project-docs`, `scripts/project-docs`, `.github/workflows/project-truth.yml`, `.github/workflows/project-truth-reconcile.yml`, `docs/process-integrity`, `docs/generated`
      Likely conflict domains: `project_truth_manifest`, `project_docs_generation`, `github_actions_project_truth`
      Contract dependencies: `project_truth_generated_docs`, `project_docs_validation`, `github_evidence_validation`
      Rationale: Completes the Project Truth delivery lifecycle so merged implementation work transitions deterministically into reconciled delivery state, active-work cleanup, and a recalculated capability frontier without inventing acceptance or priority decisions.
      - **Post-Merge Project Truth Reconciliation** (`post_merge_project_truth_reconciliation_milestone`) - milestone; status: active; owner: Bmux; repositories: Bmux, Provenance Engine; concept: project truth; layer: cross repository workflow; execution: current / Bmux; parallelism: serial
        Depends on: `project_truth_capability_frontier_governance`
        Rationale: Milestone for making post-merge reconciliation a canonical Project Truth tool and reviewable repository automation path rather than a sequence of one-off delivery metadata repair PRs.
        - **Post-Merge Project Truth Reconciliation and Capability-Frontier Advancement** (`post_merge_project_truth_reconciliation`) - slice; status: implemented; owner: Bmux; repositories: Bmux, Provenance Engine; concept: project truth; layer: cross repository workflow; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `project_truth_capability_frontier_governance`
          Enables: `app_runtime_service_lifecycle_migration`
          Expected contract domains: `post_merge_delivery_reconciliation`, `github_merge_evidence`, `active_work_state`, `capability_frontier_recalculation`, `reconciliation_pr_deduplication`
          Expected code areas: `tools/project-docs/project_docs.py`, `tools/project-docs/tests/test_project_docs.py`, `tools/project-docs/README.md`, `project/README.md`, `project/project-state.yaml`, `project/repo-status.yaml`, `project/schema/project-state.schema.json`, `.github/workflows/project-truth.yml`, `.github/workflows/project-truth-reconcile.yml`, `docs/process-integrity/post-merge-reconciliation-audit.md`, `docs/generated`
          Likely conflict domains: `project_truth_manifest`, `project_docs_generation`, `github_evidence_validation`, `github_actions_project_truth`
          Contract dependencies: `project_truth_generated_docs`, `project_docs_validation`, `github_evidence_validation`
          Worktree required: true
          Evidence: BrianBusby/bmux@176e0f0e2758, BrianBusby/bmux@c01dd4b3caf6, BrianBusby/bmux@3cae52c200c6, BrianBusby/bmux#98 by [BrianBusby](https://github.com/BrianBusby), BrianBusby/bmux#99 by [BrianBusby](https://github.com/BrianBusby), BrianBusby/bmux#101 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Add a canonical reconcile check/apply command that reads Project Truth and GitHub evidence, applies only mechanically justified delivery transitions, clears stale active work, advances ready candidates, regenerates docs atomically, and reports remaining human planning decisions.
          Acceptance criteria: Reconciliation check mode is read-only, actionable, and exits nonzero when safe changes or explicit decisions remain.; Reconciliation apply mode updates only canonical manifests and generated docs, validates in a temporary copy, stages destination-side replacements with rollback, and is idempotent on a second run.; Merged PR evidence records merge timestamp and merge commit identity after GitHub verification.; Active branch/worktree assignments for completed delivery are cleared without selecting the next priority automatically.; Capability-frontier candidates whose declared gates are now satisfied become ready but remain unselected until a human chooses them.; CI detects stale recorded delivery evidence and post-merge automation opens or updates one bounded reconciliation PR with explicit remote-branch lease protection, validates safe diffs without discarding unrelated explicit decisions, then dispatches normal validation workflows for that branch.
    - **App Runtime Composition and Test Isolation** (`app_runtime_composition_and_test_isolation`) - phase; status: active; owner: Bmux; repositories: Bmux, Provenance Engine; concept: platform; layer: platform; execution: current / Bmux; parallelism: serial
      Depends on: `workspace_coding_agent_session_linkage_hardening`
      Expected contract domains: `production_runtime_startup`, `explicit_test_runtime_capabilities`, `service_readiness_and_teardown`
      Expected code areas: `Sources/bmuxApp.swift`, `Sources/AppDelegate*.swift`, `Sources/App/BmuxAppRuntime*.swift`, `Sources/WorkProvenance/*.swift`, `bmuxTests/*RuntimeCompositionTests.swift`
      Rationale: Gives background app services explicit construction, startup, readiness, failure, and teardown ownership so production starts them deliberately and app-host tests activate only requested capabilities.
      - **App Runtime Composition Migration** (`app_runtime_composition_migration`) - milestone; status: active; owner: Bmux; repositories: Bmux, Provenance Engine; concept: platform; layer: platform; execution: current / Bmux; parallelism: serial
        Depends on: `workspace_coding_agent_session_linkage_hardening`
        Rationale: Milestone for migrating app background service lifecycle ownership from scattered app-host side effects into explicit production/test runtime composition and for sequencing remaining service families by ownership boundary.
        - **Deterministic App Runtime Composition and App-Host Test Isolation** (`deterministic_app_runtime_composition`) - slice; status: implemented; owner: Bmux; repositories: Bmux, Provenance Engine; concept: platform; layer: platform; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `workspace_coding_agent_session_linkage_hardening`
          Enables: `app_runtime_service_lifecycle_migration`
          Expected contract domains: `app_runtime_service_construction`, `production_startup_lifecycle`, `app_host_test_runtime_capabilities`, `work_provenance_runtime_readiness`, `deterministic_teardown`
          Expected code areas: `Sources/bmuxApp.swift`, `Sources/AppDelegate*.swift`, `Sources/App/BmuxAppRuntime*.swift`, `Sources/WorkProvenance/*.swift`, `Sources/Mobile/AgentChat/AgentChatTranscriptPromptEvidenceSeeder.swift`, `Sources/Mobile/AgentChat/AgentChatTranscriptService.swift`, `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineSQLite/ProvenanceSQLiteRepository*.swift`, `bmuxTests/AppRuntimeCompositionTests.swift`, `bmuxTests/AgentChatSessionRegistryLifecycleTests.swift`, `bmuxTests/PromptSessionLinkProductionLifecycleTests.swift`, `Packages/macOS/ProvenanceEngine/Tests/ProvenanceEngineSQLiteTests/TurnOutcomeProjectionTests.swift`
          Likely conflict domains: `app_startup`, `work_provenance_runtime_startup`, `agent_chat_telemetry_projection`, `app_host_test_bootstrap`
          Contract dependencies: `workspace_coding_agent_session_association`, `factual_session_projection`
          Worktree required: true
          Evidence: BrianBusby/bmux@2a08fa2ce324, BrianBusby/bmux#97 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Move WorkProvenanceRuntime construction/startup and related agent-chat PE projection startup behind one app-runtime composition owner so production starts PE deliberately, default app-host tests cannot open the production PE database, opted-in tests use isolated storage, and migrated services expose deterministic readiness/failure/teardown.
          Acceptance criteria: App runtime composition is the only production source path that constructs the live WorkProvenanceRuntime.; BmuxAppRuntimeServices is the only production source path that starts PE workspace observation and agent-chat execution telemetry projection.; Default app-host XCTest composition disables PE without opening the production PE database.; Tests can opt into PE with a temporary home directory and observe ready, failed, and stopped lifecycle states without sleeps or timing assertions.; Runtime shutdown cancels migrated observation work and releases owned lifecycle tasks.; A source guard prevents migrated app entrypoints from bypassing the composition boundary.; Existing Session-tab production lifecycle coverage still reaches PE readiness through deterministic task completion.; Production PE prompt evidence appends scope turn-outcome evidence acquisition to the affected session instead of scanning unrelated ledger history.; Agent-chat startup prompt seeding skips ended historical Codex hook-store records while preserving non-ended live startup backfill and live UserPromptSubmit prompt evidence.
        - **Mobile Host and Presence Lifecycle Migration** (`app_runtime_service_lifecycle_migration`) - slice; status: implemented; owner: Bmux; repositories: Bmux; concept: platform; layer: platform; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `deterministic_app_runtime_composition`
          Enables: `app_runtime_browser_devtools_lifecycle_migration`
          Expected contract domains: `mobile_host_listener`, `network_path_monitor`, `mobile_route_publication`, `presence_heartbeat`, `mobile_event_observers`
          Expected code areas: `Sources/AppDelegate*.swift`, `Sources/App/BmuxAppRuntime*.swift`, `Sources/Mobile`, `Sources/Cloud`, `bmuxTests/*Mobile*Tests.swift`, `bmuxTests/AppRuntimeCompositionTests.swift`
          Likely conflict domains: `app_delegate_startup`, `app_host_test_side_effects`, `global_singletons`
          Gate `runtime_composition_validated`: requires `deterministic_app_runtime_composition` maturity validated; reason: Additional background services should migrate only after the first PE-backed production/test composition path is validated.
          Evidence: BrianBusby/bmux@206c515d2fe5, BrianBusby/bmux#100 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Follow-up Process Integrity slice to migrate the macOS mobile-host listener, network-path monitoring, route publication, presence heartbeat, device registry route publication, paired-Mac backup route publication, and directly coupled mobile event observers behind the app-runtime composition boundary.
          Acceptance criteria: BmuxAppRuntimeConfiguration exposes an explicit mobile-host/presence capability that production enables and default XCTest composition disables.; AppDelegate and migrated app startup/termination paths can only start, sync, or stop the selected service family through BmuxAppRuntimeServices.; Focused tests can opt into mobile-host/presence with injected dependencies and no real listener bind, path monitor, route publication, presence heartbeat, device registry, or paired-Mac backup traffic.; Mobile-host lifecycle state distinguishes disabled-by-composition, disabled-by-settings, starting, ready/listening, degraded, failed, stopping, and stopped states.; Preferred-port fallback is degraded-but-listening, while presence or route-publication failure degrades publication without failing a healthy local listener.; Settings enable, disable, re-enable, and auth-availability changes reconcile through one runtime owner without duplicate listeners, observers, monitors, or presence loops.; Shutdown cancels composition-owned settings/status observers, workspace-list observers, render observation, route publication, presence heartbeat, device registry publication, paired-Mac backup publication, listener/path monitoring, and active mobile-host connections.; Retained singleton compatibility access cannot become a second lifecycle owner, and removal conditions are documented.; A runtime-composition boundary guard rejects migrated direct startup/configuration/termination calls outside the declared runtime owner.; Production-path coverage exercises production configuration through app runtime composition into mobile-host readiness, route publication evaluation, and deterministic shutdown.
        - **Browser and DevTools Lifecycle Migration** (`app_runtime_browser_devtools_lifecycle_migration`) - slice; status: implemented; owner: Bmux; repositories: Bmux; concept: platform; layer: platform; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `app_runtime_service_lifecycle_migration`
          Enables: `app_runtime_sidebar_git_pr_lifecycle_migration`
          Expected contract domains: `browser_system_proxy_observation`, `browser_profile_and_webview_lifecycle`, `devtools_inspector_lifecycle`, `browser_focus_and_address_observers`, `production_startup_readiness_shutdown`
          Expected code areas: `Sources/AppDelegate*.swift`, `Sources/App/BmuxAppRuntime*.swift`, `Sources/Panels/BrowserSystemProxyWatcher.swift`, `Sources/Panels/*Browser*.swift`, `Sources/KeyboardShortcutContext.swift`, `Packages/macOS/BmuxBrowser`, `bmuxTests/*Browser*Tests.swift`, `Packages/macOS/BmuxBrowser/Tests`
          Likely conflict domains: `app_delegate_startup`, `browser_singletons`, `webview_inspector_teardown`, `app_host_test_side_effects`
          Contract dependencies: `app_runtime_composition_boundary`, `app_host_test_runtime_isolation`
          Worktree required: true
          Gate `mobile_presence_runtime_validated`: requires `app_runtime_service_lifecycle_migration` maturity validated; reason: Browser and DevTools ownership should migrate only after the first non-PE service family proved the runtime composition pattern.
          Evidence: BrianBusby/bmux@aa63c9218b3e, BrianBusby/bmux@cd3d97f2e161, BrianBusby/bmux#103 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Browser and DevTools lifecycle ownership is the next safest and highest-value Process Integrity slice because the current source still starts BrowserSystemProxyWatcher and browser/inspector teardown paths through AppDelegate, window, and panel entrypoints while the service family remains cohesive enough for one explicit runtime owner.
          Acceptance criteria: Browser lifecycle configuration is explicit.; Runtime services own browser startup readiness failure and shutdown.; Test dependencies are isolated.; AppDelegate window panel and shortcut paths cannot become second owners.; Shutdown cancels proxy watchers focus observers inspectors and browser tasks.; Production-path coverage exercises readiness and teardown.; A source guard rejects migrated Browser and DevTools bypasses.
        - **Sidebar Git and Pull-Request Observation Lifecycle Migration** (`app_runtime_sidebar_git_pr_lifecycle_migration`) - slice; status: implemented; owner: Bmux; repositories: Bmux; concept: platform; layer: platform; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `app_runtime_browser_devtools_lifecycle_migration`
          Enables: `app_runtime_notification_push_lifecycle_migration`
          Expected contract domains: `sidebar_git_metadata_observation`, `pull_request_observation`, `custom_sidebar_pr_state`, `sidebar_socket_and_workspace_display_consistency`, `production_startup_readiness_shutdown`
          Expected code areas: `Sources/App/BmuxAppRuntime*.swift`, `Sources/BmuxGit`, `Sources/BmuxSidebar`, `Sources/TabManager+SidebarGitHosting.swift`, `Sources/Workspace+CustomSidebarPullRequests.swift`, `Sources/WorkProvenance/WorkProvenanceObservationService.swift`, `Packages/macOS/BmuxControlSocket`, `bmuxTests/*Sidebar*Tests.swift`, `bmuxTests/*PullRequest*Tests.swift`
          Likely conflict domains: `sidebar_git_cache`, `pull_request_refresh`, `workspace_display_observation`, `custom_sidebar_lifecycle`
          Contract dependencies: `app_runtime_composition_boundary`, `browser_runtime_lifecycle`
          Worktree required: true
          Gate `browser_runtime_validated`: requires `app_runtime_browser_devtools_lifecycle_migration` maturity validated; reason: Sidebar Git and PR observation should migrate after browser runtime ownership removes adjacent AppDelegate and panel startup churn.
          Evidence: BrianBusby/bmux@5170a25a676f, BrianBusby/bmux@1ab0c501da78, BrianBusby/bmux@fd6e7f418327, BrianBusby/bmux@12aa530823b1, BrianBusby/bmux@53d590c359fa, BrianBusby/bmux@c10801552c67, BrianBusby/bmux@49889761a974, BrianBusby/bmux@00834cf2161b, BrianBusby/bmux@3506348ed89f, BrianBusby/bmux@d59d0d69f387, BrianBusby/bmux#105 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Sidebar Git and PR observation remains a separate lifecycle family from Browser and DevTools because it owns GitHub CLI/git process observation, sidebar row refresh state, and custom-sidebar PR surfaces rather than webview or inspector resources.
          Acceptance criteria: One runtime owner starts reconciles and stops sidebar Git and PR observation.; Git GitHub CLI PR and workspace-display dependencies are injected or isolated.; Sidebar custom-sidebar socket and workspace-display consumers read the same state.; Lifecycle state exposes readiness degraded failure cancellation and stopped behavior.; Shutdown cancels Git and PR observation tasks row refresh work and publication.; A source guard rejects migrated Git and PR observation bypasses.; Production-path coverage exercises runtime composition and teardown.
        - **Notification and Push-Registration Lifecycle Migration** (`app_runtime_notification_push_lifecycle_migration`) - slice; status: implemented; owner: Bmux; repositories: Bmux; concept: platform; layer: platform; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `app_runtime_sidebar_git_pr_lifecycle_migration`
          Enables: `app_runtime_menu_bar_presentation_lifecycle_migration`
          Expected contract domains: `user_notification_configuration`, `phone_push_client_auth_and_send`, `push_registration`, `notification_delivery_teardown`
          Expected code areas: `Sources/AppDelegate*.swift`, `Sources/App/BmuxAppRuntime*.swift`, `Sources/Cloud/PhonePushClient.swift`, `Sources/Notifications`, `bmuxTests/NotificationAndMenuBarTests.swift`, `bmuxTests/MobileHostAuthorizationTests.swift`
          Likely conflict domains: `app_delegate_startup`, `user_notifications_delegate`, `phone_push_client_singleton`, `mobile_host_presence`
          Contract dependencies: `app_runtime_composition_boundary`, `mobile_host_presence_lifecycle`
          Worktree required: true
          Execution notes: Selected on 2026-09-09 after PR #106 reconciled sidebar Git/PR delivery on main at b8599efb3b9eb68fdf8e2ce58afa52d8adc5cafe. Implemented in branch app-runtime-notification-push-lifecycle with commit 1bbd6f0e1af1047c3328970de1d0cd17cae62e51; PR #107 is open for delivery and remains unmerged. CI guard repair commit d639267b9c9bdc9b722c1e10b45b23309eeaa843 keeps TerminalNotificationStore within the tracked Swift file-length budget.
          Gate `sidebar_git_pr_runtime_validated`: requires `app_runtime_sidebar_git_pr_lifecycle_migration` maturity validated; reason: Notification and push lifecycle work should wait until the higher-churn sidebar observation family has a single owner.
          Evidence: BrianBusby/bmux@d346716251aa, BrianBusby/bmux@1bbd6f0e1af1, BrianBusby/bmux@d67f4bfefae5, BrianBusby/bmux@d639267b9c9b, BrianBusby/bmux@fa364e7a963d, BrianBusby/bmux#107 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: PhonePushClient configuration and notification setup remain app-host background services but are coupled to notification delivery and push registration rather than to the already migrated mobile-host listener and presence loop.
          Acceptance criteria: One runtime owner configures notifications push registration and PhonePushClient lifecycle.; Production and XCTest configuration explicitly enables or disables the capability.; Tests inject notification auth network and registration dependencies.; Lifecycle state distinguishes disabled ready degraded failed stopping and stopped behavior.; Shutdown cancels push sends dismissal drain observers and registration tasks.; Retained singleton access cannot become a second lifecycle owner.; Production-path coverage exercises readiness and deterministic teardown.; A source guard rejects migrated notification and push bypasses.
        - **Menu-Bar and Presentation Preference Lifecycle Migration** (`app_runtime_menu_bar_presentation_lifecycle_migration`) - slice; status: implemented; owner: Bmux; repositories: Bmux; concept: platform; layer: platform; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `app_runtime_notification_push_lifecycle_migration`
          Expected contract domains: `menu_bar_extra_visibility`, `activation_policy_sync`, `presentation_user_defaults_observation`, `production_startup_readiness_shutdown`
          Expected code areas: `Sources/AppDelegate*.swift`, `Sources/App/BmuxAppRuntime*.swift`, `Sources/MenuBar`, `Sources/Settings`, `bmuxTests/NotificationAndMenuBarTests.swift`
          Likely conflict domains: `app_delegate_startup`, `user_defaults_observation`, `activation_policy`, `menu_bar_state`
          Contract dependencies: `app_runtime_composition_boundary`
          Execution notes: Selected on 2026-09-09 after PR #108 reconciled notification/push delivery on main at af91c7601ef566a33e60a32b2b7f5c12b26a1abf. Implemented in branch app-runtime-menu-bar-presentation-lifecycle with commit 1c23c7b2cf98212ccd501025003481ac5dacaaee and review boundary hardening commit 4b6886f2ca79c2af6870be78df189c4a029547f4; PR #109 merged on 2026-09-09 at 55f6d6487fa84e08560cb70c0d727aeff9d3eeb9. Human acceptance is not claimed.
          Gate `notification_push_runtime_validated`: requires `app_runtime_notification_push_lifecycle_migration` maturity validated; reason: Menu-bar presentation lifecycle should migrate after notification ownership clarifies AppDelegate startup and delegate responsibilities.
          Evidence: BrianBusby/bmux@4bbc3dedb35a, BrianBusby/bmux@1c23c7b2cf98, BrianBusby/bmux@4b6886f2ca79, BrianBusby/bmux@55f6d6487fa8, BrianBusby/bmux#109 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Menu-bar visibility activation policy and presentation preference observation are a distinct AppDelegate-owned service family and should not be bundled into notification or browser lifecycle work.
          Acceptance criteria: One runtime owner manages menu-bar visibility activation policy and preferences.; Production and test configuration explicitly selects the capability.; Tests inject UserDefaults menu-bar and activation-policy dependencies.; Startup and settings changes reconcile through deterministic lifecycle state.; Observer teardown is complete.; AppDelegate and settings entrypoints call the runtime owner.; Production-path coverage verifies startup settings reconciliation and shutdown.; A source guard rejects migrated menu-bar and presentation bypasses.
        - **Residual App-Host Background Service Audit** (`app_runtime_residual_app_host_service_audit`) - slice; status: deferred; owner: Bmux; repositories: Bmux; concept: platform; layer: platform; execution: deferred / Bmux; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: captured
          Depends on: `app_runtime_browser_devtools_lifecycle_migration`, `app_runtime_sidebar_git_pr_lifecycle_migration`, `app_runtime_notification_push_lifecycle_migration`, `app_runtime_menu_bar_presentation_lifecycle_migration`
          Expected contract domains: `updater_lifecycle`, `global_search_lifecycle`, `hotkey_lifecycle`, `feature_flag_lifecycle`, `renderer_realization_lifecycle`, `hibernation_lifecycle`, `session_snapshot_lifecycle`
          Expected code areas: `Sources/AppDelegate*.swift`, `Sources/App/BmuxAppRuntime*.swift`, `Sources/GlobalSearch*`, `Sources/SystemWideHotkey*`, `Sources/AgentHibernation*`, `Sources/RendererRealization*`, `Sources/Session*`
          Likely conflict domains: `app_delegate_startup`, `global_singletons`, `app_host_test_side_effects`
          Execution notes: Requires a fresh post-migration audit after the named Browser sidebar notification push and menu-bar families move behind runtime composition.
          Rationale: Remaining AppDelegate-started background services may still include production startup readiness failure or shutdown behavior outside BmuxAppRuntimeServices, but their boundaries should be redrawn only after the currently identified high-risk service families are migrated.
          Acceptance criteria: Inventory all remaining production startup readiness failure observer and shutdown behavior outside BmuxAppRuntimeServices.; Classify each remaining service as already owned migrate next retain with owner or outside the runtime-services boundary.; Any selected migration must require configuration lifecycle state test isolation teardown production coverage and a source guard.
    - **Provenance Runtime Policy Follow-Ups** (`provenance_runtime_policy_followups`) - phase; status: planned; owner: Bmux; repositories: Bmux, Provenance Engine; concept: evidence and factual state; layer: evidence store; execution: planned / Bmux; parallelism: conditional
      Depends on: `deterministic_app_runtime_composition`
      Expected contract domains: `local_pe_store_runtime_policy`, `workspace_display_file_watcher_policy`, `transcript_import_boundary`
      Likely conflict domains: `work_provenance_runtime`, `provenance_engine_sqlite_store`, `project_truth_manifest`
      Rationale: Captures narrower runtime findings discovered during the patched-area audit without turning them into remote hosted or multi-user database work.
      - **Provenance Runtime Follow-Up Hardening** (`provenance_runtime_followup_hardening`) - milestone; status: planned; owner: Bmux; repositories: Bmux, Provenance Engine; concept: evidence and factual state; layer: evidence store; execution: planned / Bmux; parallelism: conditional
        Depends on: `deterministic_app_runtime_composition`
        Rationale: Groups follow-ups where the PE runtime is already composed but local watcher import and store policy still need explicit bounds.
        - **Workspace Display File-Watcher Churn Policy** (`workspace_display_file_watcher_churn_policy`) - slice; status: deferred; owner: Bmux; repositories: Bmux, Provenance Engine; concept: workspace display; layer: deterministic current state; execution: deferred / Bmux; parallelism: conditional; delivery: proposed; acceptance: proposed; maturity: ready
          Depends on: `deterministic_app_runtime_composition`
          Expected contract domains: `workspace_display_current_state_subscription`, `sqlite_wal_shm_event_coalescing`, `main_actor_work_bounds`
          Expected code areas: `Sources/WorkProvenance/WorkspaceDisplayCurrentStateFileWatcher.swift`, `Sources/WorkProvenance/WorkspaceDisplayCurrentStateSubscription.swift`, `Sources/WorkProvenance/WorkspaceDisplayCurrentStateStore.swift`, `bmuxTests/*WorkspaceDisplay*Tests.swift`
          Likely conflict domains: `workspace_display_current_state`, `work_provenance_runtime_observation`
          Execution notes: Deferred behind higher-risk lifecycle ownership because the issue is bounded and currently mitigated by runtime composition.
          Rationale: The workspace-display Current State file watcher can receive repeated SQLite WAL and SHM changes and rescan candidate paths on the main actor; the cleanup is local watcher policy, not a remote or multi-user database redesign.
          Acceptance criteria: Distinguish parent-directory discovery from database WAL and SHM churn events.; Coalesce repeated SQLite companion-file changes without losing required current-state refreshes.; Bound or move path scanning work so WAL and SHM activity cannot monopolize the main actor.; Preserve deterministic subscription teardown and workspace-display refresh semantics.; Replace sleeps or timing guesses in focused coverage with observable watcher events or controllable scheduling.
        - **Local PE SQLite Multi-Writer Policy** (`pe_shared_sqlite_writer_policy`) - slice; status: deferred; owner: Bmux; repositories: Bmux, Provenance Engine; concept: evidence and factual state; layer: evidence store; execution: deferred / Bmux; parallelism: conditional; delivery: proposed; acceptance: proposed; maturity: captured
          Depends on: `deterministic_app_runtime_composition`
          Expected contract domains: `local_sqlite_writer_policy`, `tagged_debug_app_store_isolation`, `cli_and_hook_store_access`, `contention_diagnostics`
          Expected code areas: `Sources/WorkProvenance/WorkProvenanceStorageLocation.swift`, `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineSQLite`, `CLI`, `scripts`, `bmuxTests`, `Packages/macOS/ProvenanceEngine/Tests`
          Likely conflict domains: `provenance_engine_sqlite_store`, `work_provenance_runtime_observation`, `tagged_debug_runtime`
          Execution notes: Requires a design decision about local single-user SQLite ownership across production app tagged Debug app hooks and CLI before implementation.
          Rationale: Dogfood showed multiple local app instances can contend for the shared production PE SQLite database. The captured cleanup is an explicit local writer policy and diagnostics decision; it does not imply remote hosting or a multi-user database unless a future Project Truth node chooses that product direction.
          Acceptance criteria: Inventory production app tagged Debug app hook CLI and test access to the local PE SQLite store.; Decide and document one local writer or isolation policy including tagged Debug store behavior.; Preserve existing single-user local PE behavior unless a separate Project Truth decision changes the storage model.; Add diagnostics that make contention source and selected store path visible.; Add deterministic contention coverage without relying on elapsed-duration assertions.
        - **Historical Codex Transcript Import Startup Boundary Guard** (`codex_historical_import_startup_boundary_guard`) - slice; status: deferred; owner: Bmux; repositories: Bmux, Provenance Engine; concept: execution telemetry; layer: evidence adapters; execution: deferred / Bmux; parallelism: conditional; delivery: proposed; acceptance: proposed; maturity: ready
          Depends on: `deterministic_app_runtime_composition`
          Expected contract domains: `explicit_transcript_import`, `live_startup_backfill`, `agent_chat_prompt_evidence`
          Expected code areas: `CLI/BMUXCLI+ProvenanceImport.swift`, `Sources/Mobile/AgentChat/AgentChatTranscriptPromptEvidenceSeeder.swift`, `Sources/Mobile/AgentChat/AgentChatTranscriptService.swift`, `Sources/App/BmuxAppRuntime*.swift`, `bmuxTests/*AgentChat*Tests.swift`, `bmuxTests/*Prompt*Tests.swift`
          Likely conflict domains: `agent_chat_telemetry_projection`, `codex_prompt_evidence`, `work_provenance_runtime_startup`
          Execution notes: Ready as a narrow guard slice, but deferred because current startup behavior already excludes ended historical records.
          Rationale: Historical Codex transcript import must remain an explicit bounded CLI or maintenance operation rather than quietly returning as an app-startup side effect.
          Acceptance criteria: App startup cannot invoke all-history Codex transcript import or parse ended historical transcript files.; The explicit bmux provenance import codex-transcripts operation remains available bounded and testable.; Live startup backfill for non-ended hook-store sessions and live prompt evidence remains preserved.; A source or behavior guard prevents future app-startup paths from reintroducing broad historical import.; Focused coverage proves historical import stays explicit while live prompt evidence still records through the production path.
    - **Workspace Mutation Path Integrity** (`workspace_mutation_path_integrity`) - phase; status: planned; owner: Bmux; repositories: Bmux; concept: platform; layer: platform; execution: planned / Bmux; parallelism: serial
      Expected contract domains: `canonical_workspace_actions`, `config_workspace_launch`, `mutation_path_guards`
      Likely conflict domains: `workspace_creation`, `workspace_title_color_mutation`, `project_truth_manifest`
      Rationale: Tracks remaining known bypasses of canonical workspace mutation paths after the shared mutation-path audits.
      - **Config Workspace Launch Canonicalization** (`config_workspace_launch_canonicalization_milestone`) - milestone; status: planned; owner: Bmux; repositories: Bmux; concept: platform; layer: platform; execution: planned / Bmux; parallelism: serial
        Rationale: Bounded milestone for eliminating the documented category-D config-launch workspace mutation bypass without expanding into unrelated workspace cleanup.
        - **Config Workspace-Launch Canonicalization** (`config_workspace_launch_canonicalization`) - slice; status: deferred; owner: Bmux; repositories: Bmux; concept: platform; layer: platform; execution: deferred / Bmux; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: ready
          Expected contract domains: `config_workspace_creation`, `canonical_workspace_action_path`, `workspace_identity_title_color_focus`, `mutation_path_guard`
          Expected code areas: `Sources/BmuxConfigExecutor+WorkspaceLaunch.swift`, `Sources/WorkspaceActions`, `Sources/TabManager*.swift`, `scripts/check-canonical-workspace-mutations.sh`, `docs/canonical-mutation-paths.md`, `bmuxTests/*Workspace*Tests.swift`, `bmuxTests/*Config*Tests.swift`
          Likely conflict domains: `workspace_creation`, `workspace_title_mutation`, `workspace_color_mutation`, `workspace_restoration`
          Execution notes: Implementation-ready but intentionally ordered after the remaining uncontrolled production lifecycle owners.
          Rationale: Sources/BmuxConfigExecutor+WorkspaceLaunch.swift remains the known category-D bypass for config-launched workspace creation retitling and recoloring. The cleanup should route that adapter through the canonical workspace action path only.
          Acceptance criteria: Config-launched workspace creation title color focus and restoration behavior matches normal workspace actions.; Regression coverage verifies workspace identity title color focus and relevant restoration behavior.; docs/canonical-mutation-paths.md no longer lists config launch as a category-D bypass.; scripts/check-canonical-workspace-mutations.sh is extended if needed to prevent a repeat bypass.; The slice does not broaden into unrelated workspace mutation cleanup unless inspection proves another adapter bypass is inseparable.
    - **Test Determinism Integrity** (`test_determinism_integrity`) - phase; status: planned; owner: Bmux; repositories: Bmux, Provenance Engine; concept: platform; layer: platform; execution: planned / Bmux; parallelism: conditional
      Expected contract domains: `deterministic_test_readiness`, `controllable_clocks`, `observable_events`, `allowlist_burndown`
      Likely conflict domains: `test_infrastructure`, `app_runtime_tests`, `socket_tests`, `ui_tests`
      Rationale: Captures the grandfathered nondeterministic-test allowlist as deliberate debt that must be burned down through real deterministic behavior, not by deleting suppressions.
      - **Test Determinism Allowlist Burn-Down** (`test_determinism_allowlist_burndown`) - milestone; status: planned; owner: Bmux; repositories: Bmux, Provenance Engine; concept: platform; layer: platform; execution: planned / Bmux; parallelism: conditional
        Rationale: Burn down .github/test-determinism-allowlist.txt from twenty grandfathered findings to zero through reviewable subsystem slices.
        Acceptance criteria: The allowlist reaches zero entries only after each underlying nondeterminism is corrected.; Sleep-then-assert tests use observable readiness events deterministic polling injected scheduling or controllable clocks.; Elapsed-duration assertions are replaced with behavior-level readiness timeout contracts or clock-injected assertions.; Removing an allowlist line without fixing its underlying nondeterminism does not count as completion.
        - **Swift Package Test Determinism Burn-Down** (`test_determinism_swift_package_burndown`) - slice; status: deferred; owner: Bmux; repositories: Bmux, Provenance Engine; concept: platform; layer: platform; execution: deferred / Bmux; parallelism: conditional; delivery: proposed; acceptance: proposed; maturity: ready
          Expected contract domains: `swift_package_sleep_then_assert`, `swift_package_elapsed_duration_assertions`, `package_test_schedulers`
          Expected code areas: `Packages/Shared/BmuxAuthRuntime/Tests/BmuxAuthRuntimeTests/HostBrowserSignInFlowTests.swift`, `Packages/macOS/BmuxBrowser/Tests/BmuxBrowserTests/Omnibar/BrowserOmnibarPageFocusRepositoryTests.swift`, `Packages/macOS/BmuxControlSocket/Tests/BmuxControlSocketTests/SocketTransportIOTests.swift`, `Packages/macOS/BmuxFoundation/Tests/BmuxFoundationTests/Process/CommandRunnerTests.swift`, `Packages/macOS/BmuxSettings/Tests/BmuxSettingsTests/UserDefaultsSettingsStoreTests.swift`, `.github/test-determinism-allowlist.txt`
          Likely conflict domains: `package_test_helpers`, `browser_package_tests`, `command_runner_tests`
          Execution notes: Implementation-ready as an isolated package-test slice, but lower priority than production lifecycle ownership.
          Rationale: Five grandfathered package-test findings are isolated from app-host lifecycle migration and can be burned down through package-local deterministic readiness or clock seams.
          Acceptance criteria: Replace package-level sleeps and elapsed-duration assertions with observable readiness controllable clocks events or deterministic polling contracts.; Keep package tests behavior-level and avoid source-text or metadata-only assertions.; Remove only the allowlist lines whose underlying nondeterminism is fixed in this slice.; Run the affected package tests and the test-determinism guard.
        - **Swift App and Runtime Test Determinism Burn-Down** (`test_determinism_swift_app_runtime_burndown`) - slice; status: implemented; owner: Bmux; repositories: Bmux; concept: platform; layer: platform; execution: complete / Bmux; parallelism: conditional; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `app_runtime_notification_push_lifecycle_migration`, `app_runtime_menu_bar_presentation_lifecycle_migration`
          Expected contract domains: `app_host_runtime_readiness`, `swift_app_sleep_then_assert`, `swift_app_elapsed_duration_assertions`, `injected_scheduling`
          Expected code areas: `bmuxTests/BMUXOpenCommandTests.swift`, `bmuxTests/FileExplorerStoreTests.swift`, `bmuxTests/MobileHostAuthorizationTests.swift`, `bmuxTests/NotificationAndMenuBarTests.swift`, `bmuxTests/OmnibarAndToolsTests.swift`, `bmuxTests/RovoDevSessionIndexTests.swift`, `bmuxTests/TabManagerSessionSnapshotTests.swift`, `.github/test-determinism-allowlist.txt`
          Likely conflict domains: `app_runtime_tests`, `mobile_host_presence_tests`, `notification_menu_tests`
          Execution notes: Selected on 2026-09-15 after PR #110 reconciled Project Truth delivery on main at 9d1c3bafe6d3d5a76b95cc760dd2a4e0fbb6defc. Implementation complete in branch test-determinism-swift-app-runtime-burndown; seven corrected Swift app/runtime allowlist entries were removed after focused repeated tests and affected suites passed. Delivery remains open until the PR is merged; human acceptance is not claimed.
          Gate `notification_push_runtime_validated`: requires `app_runtime_notification_push_lifecycle_migration` maturity validated; reason: Notification and mobile-host authorization test determinism should be fixed against the migrated runtime owner.
          Gate `menu_bar_runtime_validated`: requires `app_runtime_menu_bar_presentation_lifecycle_migration` maturity validated; reason: Menu-bar duration assertions should be replaced after menu-bar lifecycle ownership is explicit.
          Evidence: BrianBusby/bmux@cf1bf749467b, BrianBusby/bmux@3a90b85b9051, BrianBusby/bmux#113 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: App and runtime determinism should follow lifecycle ownership migrations so tests target explicit readiness and teardown contracts instead of old scattered startup side effects.
          Acceptance criteria: Replace app/runtime sleeps and elapsed-duration assertions with runtime state events controllable clocks deterministic polling or injected scheduling.; Remove only corrected allowlist entries from .github/test-determinism-allowlist.txt.; Run affected bmuxTests the app/unit test target needed by the touched area and the test-determinism guard.
        - **Python Socket and Tmux Compatibility Test Determinism Burn-Down** (`test_determinism_python_socket_tmux_burndown`) - slice; status: deferred; owner: Bmux; repositories: Bmux; concept: platform; layer: platform; execution: deferred / Bmux; parallelism: conditional; delivery: proposed; acceptance: proposed; maturity: ready
          Expected contract domains: `socket_readiness`, `tmux_compatibility_readiness`, `python_polling_contracts`
          Expected code areas: `tests/test_multi_workspace_focus.py`, `tests_v2/test_browser_api_extended_families.py`, `tests_v2/test_pane_break_swap_preserve_focus.py`, `tests_v2/test_surface_list_custom_titles.py`, `tests_v2/test_tmux_compat_geometry.py`, `tests_v2/test_tmux_compat_matrix.py`, `tests_v2/test_v1_panel_creation_preserves_focus.py`, `.github/test-determinism-allowlist.txt`
          Likely conflict domains: `python_socket_harness`, `tmux_compatibility_tests`, `app_focus_tests`
          Execution notes: Implementation-ready as a harness/test slice but intentionally ordered after the higher-risk runtime ownership work.
          Rationale: Seven grandfathered Python and tmux compatibility findings can be burned down together because they share socket readiness focus preservation and polling harness behavior.
          Acceptance criteria: Replace Python sleep-then-assert behavior with explicit socket/app readiness deterministic polling contracts or observable events.; Preserve tmux compatibility semantics while removing time guesses.; Remove only corrected allowlist lines and run the affected Python suites plus the test-determinism guard.
        - **UI Test Determinism Burn-Down** (`test_determinism_ui_burndown`) - slice; status: deferred; owner: Bmux; repositories: Bmux; concept: platform; layer: consumer presentation; execution: deferred / Bmux; parallelism: conditional; delivery: proposed; acceptance: proposed; maturity: captured
          Expected contract domains: `ui_readiness`, `sidebar_ui_observation`, `xcuitest_wait_contracts`
          Expected code areas: `bmuxUITests/FeedSidebarUITests.swift`, `.github/test-determinism-allowlist.txt`
          Likely conflict domains: `ui_test_harness`, `feed_sidebar_ui`
          Execution notes: Needs a UI-harness design pass before implementation because XCUITest readiness contracts differ from unit and socket tests.
          Rationale: The remaining UI-test allowlist entry should be fixed through an explicit XCUITest readiness contract instead of being combined with unit or Python harness cleanup.
          Acceptance criteria: Identify the Feed sidebar observable UI readiness condition that replaces the sleep.; Add deterministic XCUITest waiting or app-side testing hooks without weakening the user-facing behavior under test.; Remove the UI allowlist entry only after the nondeterminism is fixed and focused UI verification passes.
    - **Legacy Bmux-Local Provenance Retirement** (`legacy_bmux_provenance_retirement`) - phase; status: planned; owner: Bmux; repositories: Bmux, Provenance Engine; concept: evidence and factual state; layer: evidence adapters; execution: planned / Bmux; parallelism: serial
      Depends on: `deterministic_app_runtime_composition`
      Expected contract domains: `legacy_bmux_local_provenance`, `pe_sdk_replacement_contracts`, `data_preservation_policy`
      Likely conflict domains: `work_provenance_runtime`, `provenance_engine_sqlite_store`, `project_truth_manifest`
      Rationale: Captures retirement of transitional bmux-local provenance storage and duplicate readers after PE adoption without deleting code or data in this planning slice.
      - **Legacy Bmux-Local Provenance Storage Retirement** (`legacy_bmux_provenance_storage_retirement_milestone`) - milestone; status: planned; owner: Bmux; repositories: Bmux, Provenance Engine; concept: evidence and factual state; layer: evidence adapters; execution: planned / Bmux; parallelism: serial
        Depends on: `deterministic_app_runtime_composition`
        Rationale: Split into inventory/decision and cleanup so legacy data preservation and retained behavior are explicit before deletion.
        - **Legacy Bmux-Local Provenance Caller Inventory and Retirement Plan** (`legacy_bmux_provenance_caller_inventory`) - slice; status: deferred; owner: Bmux; repositories: Bmux, Provenance Engine; concept: evidence and factual state; layer: evidence adapters; execution: deferred / Bmux; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: ready
          Depends on: `deterministic_app_runtime_composition`
          Enables: `legacy_bmux_provenance_storage_cleanup`
          Expected contract domains: `work_provenance_store_callers`, `legacy_client_callers`, `local_sqlite_helpers`, `pe_sdk_replacement_contracts`, `rollback_data_preservation_decision`
          Expected code areas: `Sources/WorkProvenance/WorkProvenanceStore.swift`, `Sources/WorkProvenance/BmuxLegacyProvenanceClient.swift`, `Sources/WorkProvenance/WorkProvenanceStore+BmuxLegacyProvenanceClient.swift`, `Sources/WorkProvenance/WorkProvenanceSQLiteDatabase.swift`, `Sources/WorkProvenance/ProvenanceObservabilityStore.swift`, `CLI/CLIProvenanceObservabilitySQLiteReader.swift`, `docs/provenance-integration.md`, `docs/context-efficiency/integration/provenance-engine-adoption.md`, `bmuxTests/*Provenance*Tests.swift`
          Likely conflict domains: `work_provenance_runtime`, `pe_sdk_contracts`, `observability_sqlite_readers`
          Execution notes: Ready as an inventory and decision slice, but ordered after lifecycle and mutation-path risk reduction.
          Rationale: Transitional surfaces such as WorkProvenanceStore BmuxLegacyProvenanceClient local SQLite helpers and duplicate observability readers remain in the repository. A bounded inventory slice should make every remaining production and test caller explicit before any deletion.
          Acceptance criteria: Inventory every production CLI test and documentation caller of legacy provenance storage clients helpers duplicate reads and observability paths.; Classify each caller as migrate retain temporarily delete or preserve as archival/recovery behavior.; Identify the PE SDK or contract replacement for each retained behavior that should migrate.; Confirm whether any current production capability still depends on the legacy database.; Decide where schema compatibility is required for real retained data and where it is obsolete.; Define a guard that prevents new consumer behavior from being added to the legacy path.; Record an explicit rollback and data-preservation decision before any deletion.
        - **Legacy Bmux-Local Provenance Storage Cleanup** (`legacy_bmux_provenance_storage_cleanup`) - slice; status: deferred; owner: Bmux; repositories: Bmux, Provenance Engine; concept: evidence and factual state; layer: evidence adapters; execution: deferred / Bmux; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `legacy_bmux_provenance_caller_inventory`
          Expected contract domains: `legacy_storage_deletion`, `pe_sdk_replacement`, `duplicate_source_of_truth_removal`, `data_preservation_guard`
          Expected code areas: `Sources/WorkProvenance`, `CLI`, `docs/provenance-integration.md`, `docs/context-efficiency`, `bmuxTests`, `Packages/macOS/ProvenanceEngine`
          Likely conflict domains: `work_provenance_runtime`, `provenance_engine_sqlite_store`, `observability_sqlite_readers`
          Gate `legacy_inventory_validated`: requires `legacy_bmux_provenance_caller_inventory` maturity validated; reason: Cleanup must wait for an explicit caller inventory PE replacement map and rollback/data-preservation decision.
          Rationale: Actual legacy cleanup is intentionally gated behind the inventory slice so no retained data or production behavior is deleted without a recorded decision.
          Acceptance criteria: Migrate or delete only callers classified by the validated inventory.; Confirm no current production capability depends on the legacy database before removing storage paths.; Preserve schema compatibility only where retained data requires it.; Remove duplicate sources of truth obsolete readers adapters documentation and tests.; Add or activate the guard preventing new legacy consumer behavior.; Do not delete user data without the explicit preservation/rollback decision recorded by the inventory slice.
    - **Monorepo Migration Ledger Closure** (`monorepo_migration_ledger_closure`) - phase; status: planned; owner: Bmux; repositories: Bmux, Provenance Engine; concept: project truth; layer: cross repository workflow; execution: planned / Bmux; parallelism: conditional
      Depends on: `monorepo_repository_consolidation`
      Expected contract domains: `migration_ledger_dispositions`, `open_pr_reconciliation`, `local_worktree_preservation`
      Expected code areas: `docs/planning/monorepo-migration-ledger.md`, `project/project-state.yaml`, `docs/generated`
      Likely conflict domains: `migration_planning_docs`, `project_truth_manifest`
      Rationale: The monorepo migration ledger still records pending PR and local-worktree dispositions that need explicit evidence-based closure.
      - **Monorepo Migration Disposition Closure** (`monorepo_migration_disposition_closure`) - milestone; status: planned; owner: Bmux; repositories: Bmux, Provenance Engine; concept: project truth; layer: cross repository workflow; execution: planned / Bmux; parallelism: conditional
        Depends on: `monorepo_repository_consolidation`
        Rationale: Ensure historical migration leftovers are classified as preserved recreated superseded closed or archival rather than remaining ambiguous pending state.
        - **Monorepo Migration Ledger Disposition Closure** (`monorepo_migration_ledger_disposition_closure`) - slice; status: deferred; owner: Bmux; repositories: Bmux, Provenance Engine; concept: project truth; layer: cross repository workflow; execution: deferred / Bmux; parallelism: conditional; delivery: proposed; acceptance: proposed; maturity: ready
          Depends on: `monorepo_repository_consolidation`
          Expected contract domains: `open_pull_request_disposition`, `local_worktree_disposition`, `supersession_evidence`, `archival_recovery_references`
          Expected code areas: `docs/planning/monorepo-migration-ledger.md`, `project/project-state.yaml`, `docs/generated`
          Likely conflict domains: `open_pr_branches`, `local_worktrees`, `migration_planning_docs`
          Execution notes: Evidence-ready, but deferred until higher-risk runtime and mutation-path cleanup has a clear owner.
          Rationale: Each pending PR and local worktree disposition in docs/planning/monorepo-migration-ledger.md should be resolved by evidence, without deleting local worktrees branches repositories or user changes as part of the planning capture.
          Acceptance criteria: Inspect each ledger PR and local-worktree entry against current GitHub and local repository state.; Rebase and preserve entries still useful recreate entries as current monorepo slices when part remains relevant close entries as superseded with a pointer to replacing work or preserve entries as archival/recovery references.; Update Project Truth and generated docs for any recreated superseded or newly selected work.; Do not delete local worktrees branches repositories or user changes in the closure slice.; The final ledger contains no ambiguous pending entries.
  - **V1 Foundation and Bmux Adoption** (`v1_foundation_and_adoption`) - program; status: accepted; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: v1 adoption; layer: platform; execution: complete / Shared; parallelism: serial
    Rationale: Records the accepted V1 package and first bmux adoption path without expanding the legacy flat milestone list.
    - **V1 Baseline** (`v1_baseline`) - phase; status: accepted; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: v1 adoption; layer: evidence store; execution: complete / Shared; parallelism: serial
      - **V1 Package and Slice E Adoption** (`v1_package_and_slice_e`) - milestone; status: accepted; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: v1 adoption; layer: platform; execution: complete / Shared; parallelism: serial
        - **Provenance Engine V1 package** (`provenance_engine_v1`) - slice; status: accepted; owner: Provenance Engine; repositories: Provenance Engine; concept: v1 adoption; layer: evidence store; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: accepted; mirrors: `provenance_engine_v1`
          Enables: `bmux_slice_e_adoption`
          Evidence: BrianBusby/bmux@18f5511a7c83, BrianBusby/bmux@0ed9f68b6612
        - **Bmux Provenance Engine Slice E adoption** (`bmux_slice_e_adoption`) - slice; status: accepted; owner: Bmux; repositories: Bmux, Provenance Engine; concept: v1 adoption; layer: consumer presentation; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: accepted; mirrors: `bmux_slice_e_adoption`
          Depends on: `provenance_engine_v1`
          Evidence: BrianBusby/bmux@3cbacd150176, BrianBusby/bmux@0ed9f68b6612
    - **Runtime Observation and Workspace Display** (`runtime_observation_and_workspace_display`) - phase; status: active; owner: Bmux; repositories: Bmux, Provenance Engine; concept: workspace display; layer: deterministic current state; execution: complete / Shared; parallelism: serial
      Depends on: `bmux_slice_e_adoption`
      Rationale: Captures the post-V1 adoption work that connected bmux runtime observation to Provenance Engine-owned durable context and deterministic display projections.
      - **Execution Telemetry Migration** (`execution_telemetry_migration`) - milestone; status: active; owner: Bmux; repositories: Bmux; concept: execution telemetry; layer: evidence sources; execution: complete / Bmux; parallelism: serial
        Enables: `workspace_display_durable_context`
        - **Provider-neutral execution telemetry foundation** (`execution_telemetry_foundation`) - slice; status: implemented; owner: Bmux; repositories: Bmux; concept: execution telemetry; layer: evidence sources; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: implemented; mirrors: `execution_telemetry_foundation`
          Enables: `claude_lifecycle_telemetry`
          Evidence: BrianBusby/bmux@c32ed93989c8, BrianBusby/bmux@9d7fefacbb40, BrianBusby/bmux#12 by [BrianBusby](https://github.com/BrianBusby)
        - **Claude lifecycle telemetry migration** (`claude_lifecycle_telemetry`) - slice; status: implemented; owner: Bmux; repositories: Bmux; concept: execution telemetry; layer: evidence sources; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: implemented; mirrors: `claude_lifecycle_telemetry`
          Depends on: `execution_telemetry_foundation`
          Evidence: BrianBusby/bmux@5a4a463f17e0, BrianBusby/bmux@3f49c5d5abbe, BrianBusby/bmux#13 by [BrianBusby](https://github.com/BrianBusby)
      - **Workspace Display Current State** (`workspace_display_current_state`) - milestone; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: workspace display; layer: deterministic current state; execution: complete / Shared; parallelism: serial
        Depends on: `execution_telemetry_migration`
        Enables: `richer_session_understanding`
        - **Workspace Display Durable Context and Reconciliation** (`workspace_display_durable_context`) - slice; status: implemented; owner: Bmux; repositories: Bmux, Provenance Engine; concept: workspace display; layer: deterministic current state; execution: complete / Shared; parallelism: serial; delivery: merged; acceptance: accepted; mirrors: `workspace_display_durable_context`
          Depends on: `claude_lifecycle_telemetry`
          Enables: `richer_session_understanding`
          Evidence: BrianBusby/bmux@bdf81ae0454f, BrianBusby/bmux@543161954689
          Acceptance reason: The durable workspace display context implementation is present on monorepo main with recorded implementation commits and has remained the accepted substrate for subsequent workspace resource and session-link slices.
        - **Workspace Display Prompt Resource Discovery** (`workspace_display_prompt_resource_discovery`) - slice; status: implemented; owner: Bmux; repositories: Bmux, Provenance Engine; concept: workspace display; layer: evidence sources; execution: complete / Bmux; parallelism: conditional; delivery: merged; acceptance: accepted; maturity: validated
          Depends on: `workspace_display_durable_context`
          Enables: `richer_session_understanding`
          Expected contract domains: `workspace_display_resource_evidence`, `provider_specific_extraction`, `optional_provider_resolution`, `idempotent_prompt_backfill`
          Expected code areas: `Sources/WorkProvenance/WorkProvenanceWorkspaceResourceDiscovery.swift`, `Sources/WorkProvenance/WorkProvenanceWorkspaceDisplayResourceLinker.swift`, `Sources/WorkProvenance/WorkProvenanceObservationService.swift`, `bmuxTests/WorkProvenanceWorkspaceResourceDiscoveryTests.swift`
          Likely conflict domains: `workspace_display_current_state`, `submitted_prompt_display_metadata`, `linear_ticket_resolution`
          Contract dependencies: `workspace_display_durable_context`
          Worktree required: true
          Execution notes: Workspace PR activity follow-up retains PR URLs, display metadata and observed activity timestamps in local workspace session snapshots and reconstructs available linked-session evidence; historical capture is partial and metadata polling does not advance activity time.
          Evidence: BrianBusby/bmux@9fc7061ba353, BrianBusby/bmux#93 by [BrianBusby](https://github.com/BrianBusby)
          Acceptance reason: bmux now performs bounded prompt-derived Linear resource discovery in the workspace observation path, merges it with PR-derived evidence, and writes normalized durable workspace display facts to Provenance Engine.
          Acceptance criteria: Submitted workspace prompts produce normalized Linear ticket evidence when they contain explicit Linear issue URLs or known bare ticket IDs.; Prompt evidence, stored-prompt backfill, PR title evidence, and PR branch evidence merge without duplicate ticket, ticket-link, or project-link facts.; Linear lookup enriches resolved tickets and projects when available, while unavailable authentication or resolution failure preserves unresolved IDs and explicit URLs for retry.; Sidebar and row views continue to render normalized PE workspace display metadata without provider-specific parsing.
  - **Project Truth Governance** (`project_truth_governance`) - program; status: active; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: project truth; layer: project truth; execution: current / Provenance Engine; parallelism: safe
    Rationale: Maintains canonical structured project state, generated status, and read-only CI checks that prevent authored documentation drift.
    - **Canonical Project Truth State** (`canonical_project_truth_state`) - phase; status: active; owner: Provenance Engine; repositories: Provenance Engine; concept: project truth; layer: project truth; execution: current / Provenance Engine; parallelism: serial
      - **Project Truth Manifest and CI** (`project_truth_manifest_and_ci`) - milestone; status: active; owner: Provenance Engine; repositories: Provenance Engine; concept: project truth; layer: project truth; execution: current / Provenance Engine; parallelism: serial
        - **Canonical project truth manifest and generated docs** (`canonical_project_truth_manifest`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine; concept: project truth; layer: project truth; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: implemented
          Enables: `read_only_project_truth_ci_gate`
          Evidence: BrianBusby/bmux@88a9b4e175d4
        - **Read-only Project Truth CI gate** (`read_only_project_truth_ci_gate`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine; concept: project truth; layer: cross repository workflow; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: implemented
          Depends on: `canonical_project_truth_manifest`
          Evidence: BrianBusby/bmux@df3866f697a9
        - **Phase 0A Canonical Nested Roadmap and Concept Classification** (`phase_0a_canonical_nested_roadmap`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine; concept: project truth; layer: project truth; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: implemented
          Depends on: `read_only_project_truth_ci_gate`
          Enables: `phase_0b_current_target_architecture`
          Expected contract domains: `roadmap_hierarchy`, `roadmap_dependency_validation`
          Expected code areas: `project/project-state.yaml`, `project/schema/project-state.schema.json`, `tools/project-docs`, `docs/generated`
          Likely conflict domains: `project/project-state.yaml`, `project/schema`, `tools/project-docs`, `docs/generated`
          Contract dependencies: `project_truth_generated_docs`, `project_docs_validation`
          Worktree required: true
          Evidence: BrianBusby/bmux@e278a4423f15
          Rationale: Establishes the nested dependency-aware roadmap and generated nested-roadmap view that later planning and architecture slices build on.
        - **Phase 0B Current-and-Target Architecture** (`phase_0b_current_target_architecture`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine; concept: project truth; layer: project truth; execution: complete / Provenance Engine; parallelism: safe; delivery: merged; acceptance: implemented
          Depends on: `phase_0a_canonical_nested_roadmap`
          Enables: `phase_0c_parallel_worktree_metadata`
          Expected contract domains: `current_target_architecture_status`
          Expected code areas: `docs/current-and-target-architecture.md`, `tools/project-docs`
          Likely conflict domains: `project/project-state.yaml`, `docs/generated`
          Contract dependencies: `project_truth_generated_docs`
          Worktree required: true
          Evidence: BrianBusby/bmux@533567ead8c6
          Rationale: Records the living current-and-target architecture guide and its generated status block as project-truth infrastructure without changing product implementation sequencing.
        - **Phase 0C Parallel Slice Planning and Worktree Safety Metadata** (`phase_0c_parallel_worktree_metadata`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine; concept: project truth; layer: cross repository workflow; execution: complete / Provenance Engine; parallelism: safe; delivery: merged; acceptance: implemented
          Depends on: `phase_0b_current_target_architecture`
          Expected contract domains: `roadmap_parallelism_metadata`, `active_worktree_preflight`
          Expected code areas: `project/project-state.yaml`, `project/schema/project-state.schema.json`, `project/schema/repo-status.schema.json`, `tools/project-docs`, `docs/generated`
          Likely conflict domains: `project/project-state.yaml`, `project/schema`, `tools/project-docs`, `docs/generated`
          Contract dependencies: `project_truth_generated_docs`, `project_docs_validation`
          Worktree required: true
          Evidence: BrianBusby/bmux@6fee11b0fa40
          Rationale: Adds manifest-only parallel slice planning metadata, active worktree and branch safety validation, and generated preflight visibility without assigning future work automatically.
        - **bmux and Provenance Engine monorepo consolidation** (`monorepo_repository_consolidation`) - slice; status: implemented; owner: Bmux; repositories: Bmux, Provenance Engine; concept: project truth; layer: project truth; execution: complete / Shared; parallelism: conditional; delivery: merged; acceptance: implemented
          Depends on: `phase_0c_parallel_worktree_metadata`
          Enables: `react_smart_session_foundation`, `session_work_model_contract_foundation`, `milestone_inference`, `scoped_architecture_projection`
          Expected contract domains: `monorepo_project_truth`, `provenance_engine_package_boundary`, `local_pe_dependency`, `architecture_documentation`
          Expected code areas: `Packages/macOS/ProvenanceEngine`, `bmux.xcodeproj/project.pbxproj`, `bmux.xcworkspace/contents.xcworkspacedata`, `project`, `tools/project-docs`, `scripts/project-docs`, `docs/architecture`, `docs/product`, `docs/decisions`, `.github/workflows/project-truth.yml`
          Likely conflict domains: `project_truth_manifest`, `project_docs_generation`, `provenance_engine_dependency_model`, `architecture_documentation`, `open_bmux_pe_branch_reconciliation`
          Contract dependencies: `provenance_engine_public_contracts`, `project_docs_validation`, `bmux_package_boundary_rules`
          Worktree required: true
          Conflict note: This slice intentionally freezes artificial cross-repository coordination work while active branches are inventoried and rebased or superseded in the monorepo. It must preserve PE as an independent Swift package and prohibit PE imports of bmux runtime or UI internals.
          Execution notes: One canonical bmux repository now contains the independent Provenance Engine SwiftPM package under Packages/macOS/ProvenanceEngine, with public contracts consumed locally by bmux.
          Evidence: BrianBusby/bmux@f4b96132c2c7, BrianBusby/bmux#53 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Consolidates the Git repository boundary that had become accidental coordination overhead while preserving Provenance Engine as a standalone Swift package boundary, retaining imported PE history, and replacing peer-repo Project Truth with a root-local canonical project graph.
          Acceptance reason: PR #53 merged the local Provenance Engine package, root Project Truth tooling, generated docs, and monorepo package dependency model without making PE a bmux-internal module.
        - **Project Truth dependency and capability frontier governance** (`project_truth_capability_frontier_governance`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: project truth; layer: project truth; execution: complete / Provenance Engine; parallelism: safe; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `monorepo_repository_consolidation`
          Expected contract domains: `roadmap_capability_maturity`, `roadmap_readiness_gates`, `primary_capability_frontier`
          Expected code areas: `project/project-state.yaml`, `project/repo-status.yaml`, `project/schema/project-state.schema.json`, `tools/project-docs`, `docs/generated`, `AGENTS.md`
          Likely conflict domains: `project_truth_manifest`, `project_docs_generation`, `roadmap_schema`
          Contract dependencies: `project_truth_generated_docs`, `project_docs_validation`
          Worktree required: true
          Conflict note: Infrastructure-only governance slice. It may run beside semantic-session implementation work when it does not edit product contracts, runtime behavior, or downstream PE capability code.
          Evidence: BrianBusby/bmux@0ce21dfb424d, BrianBusby/bmux@8a8a4de3064c, BrianBusby/bmux#60 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Add explicit capability maturity, readiness gates, primary frontier reporting, and stricter validation so documented future architecture cannot become implementation-ready without Project Truth authorization.
          Acceptance reason: PR #60 merged capability maturity, readiness gates, primary frontier reporting, stricter validation, and generated preflight visibility.
  - **Richer Session Understanding** (`richer_session_understanding`) - program; status: active; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: inference session work projections; execution: current / Shared; parallelism: safe; maturity: validated
    Depends on: `workspace_display_durable_context`
    Rationale: Richer coding-agent evidence and session projections are the active direction after V1 adoption and workspace-display observation. This program now explicitly supports bmux's three-view coding-session model: Native provider-native fidelity, React Terminal live interaction, and React Smart Session understanding backed by PE factual and semantic models.
    - **Trustworthy Session and Turn Visibility** (`trustworthy_session_visibility`) - phase; status: active; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: inference session work projections; execution: current / Shared; parallelism: serial
      Rationale: Evidence-backed ordinary-session understanding through the existing PE and bmux pipeline; see docs/planning/session-visibility.md.
      - **Trustworthy Session Visibility Delivery** (`session_visibility_delivery`) - milestone; status: active; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: inference session work projections; execution: current / Shared; parallelism: serial
        Rationale: Six gated end-to-end slices, beginning with observed capture and a useful ordinary unplanned session.
        - **Diagnose capture and establish baseline** (`session_visibility_baseline`) - slice; status: active; owner: Bmux; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: inference session work projections; execution: current / Shared; parallelism: serial
          Depends on: `live_terminal_codex_evidence_ingestion`, `coding_agent_evidence_source_reconciliation`
          Rationale: Draft PR
          Acceptance criteria: Trace ordinary Codex evidence to native display, capture representative replay fixtures, classify missing signals, measure observable latency, and correct confirmed defects.; Preserve plan history while exposing uncertainty consistently when later plan evidence is ambiguous, contradicted, or previously misreported.; Reconcile transcript cursor and observation health across concurrent monitors, crashes, source replacement, and replay without falsely reporting a healthy connection.
        - **Establish coherent session revisions and conditional interpretation** (`session_visibility_revision_integrity`) - slice; status: planned; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: inference session work projections; execution: planned / Shared; parallelism: serial
          Depends on: `session_visibility_baseline`
          Rationale: Draft PR
          Acceptance criteria: Preserve ambiguously linked evidence without unsupported turn joins, and establish coherent per-session revisions across ownership changes and replay, consistent snapshot reads, and conditional publication that prevents older interpretations superseding newer evidence.
        - **Deliver useful session summary** (`session_visibility_summary`) - slice; status: planned; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: inference session work projections; execution: planned / Shared; parallelism: serial
          Depends on: `session_visibility_baseline`, `session_visibility_revision_integrity`, `deterministic_turn_outcome_projection`, `session_work_model_contract_foundation`
          Rationale: See docs/planning/session-visibility.md for the gate, evidence requirements and open limitations.
          Acceptance criteria: Extend existing canonical state and one primary surface with evidence-backed objective, work, activity, attention and observation health.
        - **Explain meaningful progress** (`session_visibility_progress`) - slice; status: planned; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: inference session work projections; execution: planned / Shared; parallelism: serial
          Depends on: `session_visibility_summary`, `milestone_inference`, `blocker_approach_change_semantics`
          Rationale: See docs/planning/session-visibility.md for the gate, evidence requirements and open limitations.
          Acceptance criteria: Distinguish evidence-backed discoveries, changes and validation; evaluate any bounded synthesis against a deterministic baseline.
        - **Integrate plans and reporting** (`session_visibility_plans`) - slice; status: planned; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: inference session work projections; execution: planned / Shared; parallelism: serial
          Depends on: `session_visibility_progress`
          Rationale: See docs/planning/session-visibility.md for the gate, evidence requirements and open limitations.
          Acceptance criteria: Preserve explicit plan revisions and source distinctions, and evaluate ordinary-session reporting guidance.
        - **Make multiple sessions easy to scan** (`session_visibility_scanning`) - slice; status: planned; owner: Bmux; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: inference session work projections; execution: planned / Shared; parallelism: serial
          Depends on: `session_visibility_plans`
          Rationale: See docs/planning/session-visibility.md for the gate, evidence requirements and open limitations.
          Acceptance criteria: Apply shared state to native surfaces and validate five-session comprehension and accessibility.
        - **Prove reliability and expose coordination contract** (`session_visibility_reliability`) - slice; status: planned; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: inference session work projections; execution: planned / Shared; parallelism: serial
          Depends on: `session_visibility_scanning`
          Rationale: See docs/planning/session-visibility.md for the gate, evidence requirements and open limitations.
          Acceptance criteria: Validate replay, live multi-session behavior and performance, and expose a minimal evidence-linked read contract.
    - **Evidence and Factual State** (`richer_session_evidence_and_factual_state`) - phase; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: deterministic current state; execution: complete / Provenance Engine; parallelism: serial
      - **Richer Coding-Agent Evidence Foundation** (`richer_session_observable_evidence`) - milestone; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: evidence store; execution: complete / Provenance Engine; parallelism: serial
        Enables: `factual_session_projection_read_contract`
        - **Richer coding-agent evidence foundation** (`richer_coding_agent_evidence_foundation`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: evidence store; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: implemented; mirrors: `richer_session_work_model`; maturity: complete
          Enables: `factual_session_projection_foundation`
          Evidence: BrianBusby/bmux@9e69452a2ec2, BrianBusby/bmux@45b7188ea62d, BrianBusby/bmux@c11d54c3f8e3, BrianBusby/bmux#48 by [BrianBusby](https://github.com/BrianBusby)
          Acceptance reason: Completed-unit coding-agent evidence exists below the semantic layer; raw provider streams, private reasoning, approvals, validation, errors, and compaction remain gated follow-ups.
      - **Normal Coding-Agent Evidence Ingestion** (`normal_coding_agent_evidence_ingestion`) - milestone; status: implemented; owner: Bmux; repositories: Bmux, Provenance Engine; concept: evidence and factual state; layer: evidence sources; execution: complete / Bmux; parallelism: serial; maturity: validated
        Depends on: `richer_coding_agent_evidence_foundation`
        Enables: `factual_projection_consumer_shape_followup`, `semantic_inference_framework`
        Rationale: Ordinary Codex CLI sessions in bmux converge into PE's canonical coding-agent evidence through hook observations plus Codex JSONL transcript adaptation, without requiring Agent Chat.
        - **Codex transcript canonical evidence import** (`codex_transcript_canonical_evidence_import`) - slice; status: implemented; owner: Bmux; repositories: Bmux, Provenance Engine; concept: evidence and factual state; layer: evidence sources; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `richer_coding_agent_evidence_foundation`
          Enables: `live_terminal_codex_evidence_ingestion`
          Expected contract domains: `codex_jsonl_transcript_adapter`, `canonical_coding_agent_evidence`, `idempotent_evidence_import`
          Expected code areas: `CLI/CLIProvenanceCodexTranscriptImporter*.swift`, `CLI/BMUXCLI+ProvenanceImport.swift`, `bmuxTests/CLIProvenanceCodexTranscriptImporterTests.swift`
          Likely conflict domains: `codex_transcript_parsing`, `provenance_cli_import`
          Contract dependencies: `richer_coding_agent_evidence_foundation`, `provenance_engine_public_append_contract`
          Worktree required: true
          Evidence: BrianBusby/bmux@6329fe8ec849, BrianBusby/bmux#66 by [BrianBusby](https://github.com/BrianBusby)
          Acceptance reason: Historical Codex JSONL transcripts import into canonical PE thread, turn, prompt, plan, command, visible reasoning summary, and file-change attribution evidence with stable idempotent event IDs.
        - **Live terminal Codex evidence ingestion** (`live_terminal_codex_evidence_ingestion`) - slice; status: implemented; owner: Bmux; repositories: Bmux, Provenance Engine; concept: evidence and factual state; layer: evidence sources; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `codex_transcript_canonical_evidence_import`
          Enables: `coding_agent_evidence_source_reconciliation`
          Expected contract domains: `codex_jsonl_transcript_adapter`, `canonical_coding_agent_evidence`, `live_transcript_tail_progress`, `restart_replay_idempotence`
          Expected code areas: `CLI/CLIProvenanceCodexTranscriptImporter*.swift`, `CLI/bmux.swift`, `bmuxTests/CLIProvenanceCodexTranscriptImporterTests.swift`
          Likely conflict domains: `codex_hook_monitor`, `codex_transcript_parsing`, `provenance_cli_import`
          Contract dependencies: `codex_transcript_canonical_evidence_import`, `provenance_engine_public_append_contract`
          Worktree required: true
          Evidence: BrianBusby/bmux@29a5a5d1ea0a
          Acceptance reason: The existing Codex monitor now tails known session transcripts into PE via the shared importer, preserving partial-line safety and stable event IDs while leaving raw private reasoning/full stream persistence out of scope.
          Acceptance criteria: Active bmux-managed Codex transcript monitors append newly completed JSONL lines through the shared canonical transcript adapter.; Partial final lines remain buffered until newline completion.; Live ingestion followed by historical import is idempotent.; Restart/replay can reread existing transcript content without duplicating canonical PE events.; The shared transcript importer excludes completed assistant-message bodies and raw reasoning from new durable evidence; only visible commentary or explicit provider summary fields are eligible, and previously accepted ledger events remain replayable.
        - **Coding-agent evidence source reconciliation** (`coding_agent_evidence_source_reconciliation`) - slice; status: implemented; owner: Bmux; repositories: Bmux, Provenance Engine; concept: evidence and factual state; layer: deterministic current state; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `live_terminal_codex_evidence_ingestion`
          Enables: `semantic_inference_framework`, `react_smart_session_work_model_consumer`
          Expected contract domains: `provider_turn_identity`, `hook_transcript_reconciliation`, `factual_session_projection`, `provenance_event_sources`
          Expected code areas: `Sources/WorkProvenance/WorkProvenanceCodingAgentEvidenceRecorder+Support.swift`, `Sources/WorkspacePromptSubmit.swift`, `CLI/BMUXCLI hook feed payloads`, `bmuxTests/CLIProvenanceCodexTranscriptImporterTests.swift`, `bmuxTests/SessionProvenanceTests.swift`
          Likely conflict domains: `codex_hook_prompt_evidence`, `transcript_prompt_backfill`, `factual_session_projection_identity`
          Contract dependencies: `live_terminal_codex_evidence_ingestion`, `factual_session_projection`
          Worktree required: true
          Evidence: BrianBusby/bmux@29a5a5d1ea0a
          Acceptance reason: Hook feed payloads now forward Codex turn IDs, app-side hook evidence prefers provider turn identity, transcript prompt IDs canonicalize by provider turn when available, and focused SQLite projection coverage verifies hook-plus-live-transcript evidence appears as one factual turn.
          Acceptance criteria: Codex hook prompt evidence uses provider turn identity when the hook exposes it.; Hook and transcript prompt observations for one provider turn converge onto one canonical prompt record while preserving distinct ledger events.; Prompt-only transcript backfill does not create synthetic transcript turns that duplicate live transcript turns.; Factual session projection exposes one logical turn when hook and transcript sources observe the same Codex turn.
        - **Live Codex Evidence Convergence & Metadata Correctness** (`live_codex_evidence_convergence_correctness`) - slice; status: implemented; owner: Bmux; repositories: Bmux, Provenance Engine; concept: evidence and factual state; layer: deterministic current state; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `live_terminal_codex_evidence_ingestion`, `coding_agent_evidence_source_reconciliation`
          Enables: `milestone_inference`
          Expected contract domains: `codex_jsonl_transcript_adapter`, `live_transcript_tail_progress`, `canonical_coding_agent_evidence`, `factual_session_projection`, `session_surface_refresh`
          Expected code areas: `CLI/CLIProvenanceCodexTranscriptImporter*.swift`, `CLI/bmux.swift`, `Sources/Panels/AgentSessionFactualProjectionView.swift`, `bmuxTests/CLIProvenanceCodexTranscriptImporterTests.swift`
          Likely conflict domains: `codex_transcript_parsing`, `codex_hook_monitor`, `factual_session_projection_identity`, `session_factual_projection_consumer`
          Contract dependencies: `live_terminal_codex_evidence_ingestion`, `coding_agent_evidence_source_reconciliation`, `factual_session_projection`
          Worktree required: true
          Evidence: BrianBusby/bmux@69c1cf02314e
          Acceptance reason: Engineering Observation Period dogfood of PR
          Acceptance criteria: A long-running ordinary Codex CLI turn continues ingesting appended JSONL records while the turn is active.; Accepted live transcript evidence advances PE factual session projection revisions and factual reads.; Visible Codex commentary/progress summaries are imported only when they are completed provider-visible summary units, never from hidden reasoning content.; Provider/model/effort fields remain distinct and use authoritative Codex transcript/runtime sources.; Hook and transcript observations converge on one factual session/thread/turn without duplicate logical turns.; Historical transcript import remains idempotent after live ingestion.; An open Session surface refreshes revisioned factual state without requiring the tab to be reopened.
        - **Workspace Coding-Agent Session Linkage Hardening** (`workspace_coding_agent_session_linkage_hardening`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: deterministic current state; execution: complete / Shared; parallelism: serial; delivery: merged; acceptance: under observation; maturity: validated
          Evidence: BrianBusby/bmux@8a0163fe1b72, BrianBusby/bmux@c07b9f8bd852, BrianBusby/bmux#95 by [BrianBusby](https://github.com/BrianBusby), BrianBusby/bmux#96 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Harden the factual workspace to coding-agent session association below semantic inference so Session and Smart Session reads no longer depend on workspace display metadata as their only identity bridge.
          Acceptance reason: PR
          Acceptance criteria: Session identity is resolved through the durable PE workspace/session association read path rather than display metadata alone.; Hook-first, transcript-first, replay, restart, resume, and multiple concurrent sessions preserve deterministic workspace/session association.; User-facing Session readiness distinguishes unsupported, awaiting first prompt, association pending, projection pending, failure, and available states.
      - **Factual Session Projection Read Contract** (`factual_session_projection_read_contract`) - milestone; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: deterministic current state; execution: complete / Provenance Engine; parallelism: serial
        Depends on: `richer_session_observable_evidence`
        - **Factual session projection foundation** (`factual_session_projection_foundation`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine; concept: evidence and factual state; layer: deterministic current state; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: implemented; mirrors: `richer_session_work_model`; maturity: validated
          Depends on: `richer_coding_agent_evidence_foundation`
          Enables: `factual_projection_consumer_shape_followup`
          Evidence: BrianBusby/bmux@2add52c611e2, BrianBusby/bmux@a0f8c1fa2d0e
          Acceptance reason: First revisioned factualSessionProjection read contract returns observed thread/turn evidence without semantic inference.
        - **Factual projection consumer shape follow-up** (`factual_projection_consumer_shape_followup`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: deterministic current state; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: implemented; maturity: complete
          Depends on: `factual_session_projection_foundation`
          Enables: `deterministic_turn_outcome_projection`, `factual_agent_session_view`, `semantic_inference_framework`
          Sequence before: `deterministic_turn_outcome_projection`, `semantic_inference_framework`
          Expected contract domains: `factual_session_projection`, `deterministic_current_state`
          Expected code areas: `Sources/ProvenanceEngineContracts`, `Sources/ProvenanceEngineCore`, `Tests/ProvenanceEngineTests`, `bmux factual projection consumers`
          Likely conflict domains: `factual_session_projection_contract`, `deterministic_current_state_projection`, `bmux_consumer_contract_shape`
          Contract dependencies: `factual_session_projection_foundation`, `deterministic_current_state_api`
          Worktree required: true
          Evidence: BrianBusby/bmux@db5f21f4bb56
          Rationale: Confirmed the PE-owned consumer shape before semantic inference depends on the factual session projection.
          Acceptance reason: The public factual projection now exposes a detailed latest-turn snapshot, compact prior-turn references, compact provider-thread identities, and independent factual turn-detail retrieval while preserving deterministic evidence-only semantics and v1 decoding compatibility.
          Acceptance criteria: Confirm the factual projection shape needed by early consumers before semantic SessionWorkModel inference begins.; Preserve the boundary that deterministic Current State contains observed facts only.
        - **Deterministic Turn Outcome Projection** (`deterministic_turn_outcome_projection`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: deterministic current state; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `factual_projection_consumer_shape_followup`, `live_codex_evidence_convergence_correctness`
          Enables: `session_outcome_aggregation`
          Sequence before: `session_outcome_aggregation`, `cross_session_work_awareness`
          Expected contract domains: `turn_outcome_projection`, `field_level_evidence_provenance`, `deterministic_projection_revisions`, `validation_command_classification`
          Expected code areas: `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineContracts`, `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineSQLite`, `Packages/macOS/ProvenanceEngine/Tests/ProvenanceEngineSQLiteTests`, `Packages/macOS/ProvenanceEngine/Tests/ProvenanceEngineSDKTests`, `CLI/BMUXCLI+Provenance.swift`, `Packages/macOS/ProvenanceEngine/docs`
          Likely conflict domains: `factual_session_projection_contract`, `coding_agent_turn_projection`, `sqlite_projection_revisions`, `project_truth_manifest`, `docs/generated`
          Contract dependencies: `factual_session_projection`, `factual_session_turn_detail`, `live_codex_evidence_convergence_correctness`
          Worktree required: true
          Conflict note: This slice is PE package work inside the bmux monorepo. It must reuse accepted evidence, projection, revision, SDK, CLI, and migration conventions and must not introduce semantic summaries, cross-session ranking, or raw transcript retention.
          Evidence: BrianBusby/bmux@ef1650a81456
          Acceptance reason: Deterministic Turn Outcome Projection is implemented as a schema-v21 SQLite projection and public PE read contract for turn-level factual outcomes. It remains below Session Outcome aggregation and semantic/cross-session context assembly.
          Acceptance criteria: Build a revisioned, rebuildable factual outcome projection for one coding-agent turn from accepted canonical evidence.; Preserve supporting evidence references at field or item level and record the source evidence watermark and projection rule identity.; Represent missing optional information through unavailable, unknown, partial, or not-observed states instead of inventing objective, decisions, blockers, or resume points.; Keep duplicate, overlapping, late, corrected, and out-of-order evidence idempotent and revisioned according to deterministic rules.; Expose latest and specific revisions through the public PE SDK and bmux CLI boundary.
        - **Session Outcome aggregation** (`session_outcome_aggregation`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: evidence and factual state; layer: deterministic current state; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `deterministic_turn_outcome_projection`
          Enables: `cross_session_work_awareness`, `react_smart_session_work_model_consumer`
          Expected contract domains: `session_outcome_projection`, `turn_outcome_revision_aggregation`, `factual_session_completion_state`
          Expected code areas: `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineContracts`, `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineSQLite`, `Packages/macOS/ProvenanceEngine/Tests`, `Packages/macOS/ProvenanceEngine/docs`
          Likely conflict domains: `turn_outcome_projection`, `session_work_model_projection`, `cross_session_work_awareness`, `project_truth_manifest`
          Contract dependencies: `deterministic_turn_outcome_projection`, `factual_session_projection`, `deterministic_current_state_api`
          Worktree required: true
          Conflict note: This slice aggregates factual turn outcomes into a session outcome without adding LLM-authored summaries, semantic ranking, cross-session injection, or Knowledge Compiler output.
          Evidence: BrianBusby/bmux@2a4f2d7bc43f, BrianBusby/bmux@e0582b0feb31, BrianBusby/bmux#78 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Aggregates evidence-backed TurnOutcome revisions into one factual session-level outcome boundary so later Smart Session and cross-session handoff work can consume bounded factual units before semantic enrichment.
          Acceptance reason: Session Outcome aggregation is implemented as a schema-v22 SQLite projection and public PE read contract for session-level factual outcomes. It aggregates exact TurnOutcome revisions and remains below semantic SessionWorkModel, Smart Session UI, cross-session retrieval, context injection, and Knowledge Compiler output.
          Acceptance criteria: Build a revisioned, rebuildable factual outcome projection for one coding-agent session from accepted TurnOutcome revisions.; Track ordered constituent turns and the exact TurnOutcome revision id, content fingerprint, and source watermark used for each turn.; Preserve session lifecycle, completion state, objectives, plan states, commands, changed artifacts, validation attempts, blockers, unresolved work, resume points, repository/worktree/branch/HEAD boundaries, completeness metadata, and supporting evidence references where accepted evidence supports them.; Keep duplicate, overlapping, late, corrected, and out-of-order evidence idempotent and revisioned according to deterministic rules.; Expose latest and specific revisions through the public PE SDK and bmux CLI boundary.
    - **Semantic Understanding** (`semantic_understanding`) - phase; status: active; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: semantic understanding; layer: inference session work projections; execution: current / Provenance Engine; parallelism: serial; maturity: active
      Depends on: `factual_projection_consumer_shape_followup`, `deterministic_turn_outcome_projection`
      - **Semantic SessionWorkModel Projection** (`semantic_session_work_model_projection`) - milestone; status: active; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: semantic understanding; layer: inference session work projections; execution: current / Provenance Engine; parallelism: serial; maturity: active
        - **Semantic inference framework** (`semantic_inference_framework`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine; concept: semantic understanding; layer: inference session work projections; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `factual_projection_consumer_shape_followup`
          Enables: `first_semantic_session_inferences`, `blocker_approach_change_semantics`
          Expected contract domains: `semantic_inference_records`, `session_work_model_semantics`
          Expected code areas: `Sources/ProvenanceEngineContracts`, `Sources/ProvenanceEngineCore`, `Tests/ProvenanceEngineTests`
          Likely conflict domains: `semantic_inference_schema`, `session_work_model_projection`
          Contract dependencies: `factual_session_projection`, `evidence_reference_identity`
          Worktree required: true
          Evidence: BrianBusby/bmux@d66e847c5cb7
          Acceptance reason: Versioned semantic inference records, bounded input/invalidation/coalescing contracts, SQLite persistence, transactional supersession, and public query/publish APIs are implemented above deterministic factual projections without adding concrete semantic concepts.
          Acceptance criteria: Inference records carry supporting evidence, producer version, confidence, and supersession state.; Model-derived fields remain out of deterministic Current State.
        - **First semantic session inferences** (`first_semantic_session_inferences`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine; concept: semantic understanding; layer: inference session work projections; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `semantic_inference_framework`
          Enables: `human_readable_semantic_messaging`, `milestone_inference`, `scoped_architecture_projection`
          Expected contract domains: `semantic_session_inferences`, `session_work_model_semantics`
          Expected code areas: `Sources/ProvenanceEngineCore`, `Tests/ProvenanceEngineTests`
          Likely conflict domains: `semantic_inference_schema`, `session_work_model_projection`
          Contract dependencies: `semantic_inference_records`, `factual_session_projection`
          Worktree required: true
          Evidence: BrianBusby/bmux@50a4fb58a114
          Acceptance reason: First concrete rule-produced semantic records now materialize thread intent, turn intent, session phase, and current activity from factual session projections with structured payloads, evidence references, factual revision, producer metadata, confidence, specificity, and supersession while keeping deterministic Current State factual only.
          Acceptance criteria: Thread intent, turn intent, session phase, and current activity are evidence-backed.
        - **Human-readable semantic messaging** (`human_readable_semantic_messaging`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine; concept: semantic understanding; layer: inference session work projections; execution: complete / Provenance Engine; parallelism: safe; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `first_semantic_session_inferences`
          Enables: `clickable_semantic_explanation_ui`, `presentation_language_calibration_corpus`, `react_smart_session_foundation`, `session_work_model_contract_foundation`
          Parallel with: `presentation_language_calibration_corpus`
          Expected contract domains: `semantic_message_contract`, `session_work_model_presentation`
          Expected code areas: `Sources/ProvenanceEngineCore`, `docs/session-work-model.md`, `bmux semantic presentation consumers`
          Likely conflict domains: `semantic_message_contract`, `session_work_model_projection`
          Contract dependencies: `semantic_session_inferences`
          Worktree required: true
          Conflict note: Safe with the calibration corpus only when messaging edits stay in presentation contract code and corpus edits stay in example data.
          Evidence: BrianBusby/bmux@ec0baa4b0d83
          Acceptance reason: Human-readable semantic message contracts, deterministic default rendering for first coding-agent semantic kinds, SQLite message cache/history persistence, public publish/query/materialization APIs, and coverage for wording, policy separation, supersession, rollback, retrieval, and Current State separation are implemented.
          Acceptance criteria: Semantic inference records can be rendered into cached concise and expanded messages.; Message records preserve structured semantic meaning, provenance, confidence, specificity, producer, policy, history, and supersession.; Presentation wording remains separate from semantic inference truth and deterministic Current State.
        - **SessionWorkModel contract foundation** (`session_work_model_contract_foundation`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: semantic understanding; layer: inference session work projections; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `human_readable_semantic_messaging`
          Enables: `react_smart_session_initial_work_model_consumer`, `react_smart_session_work_model_consumer`
          Expected contract domains: `session_work_model_contract`, `factual_semantic_provenance`, `semantic_inference_records`
          Expected code areas: `Sources/ProvenanceEngineContracts`, `Sources/ProvenanceEngineCore`, `Tests/ProvenanceEngineTests`, `docs/session-work-model.md`
          Likely conflict domains: `session_work_model_projection`, `semantic_inference_contract`, `factual_session_projection_contract`
          Contract dependencies: `factual_session_projection`, `semantic_inference_records`, `semantic_session_inferences`
          Worktree required: true
          Conflict note: Define the PE-owned contract before bmux builds richer Smart Session presentation so bmux consumes a revisioned model instead of composing its own semantic interpretation.
          Evidence: BrianBusby/bmux@c623bf26bd8a, BrianBusby/bmux@979bdf0d4056, BrianBusby/bmux#57 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Introduce the first revisioned PE-owned SessionWorkModel snapshot contract for Smart Session consumers. The contract preserves evidence references, deterministic factual projections, semantic inference records, and presentation boundaries without using semantic messages as truth input.
          Acceptance reason: PR #57 merged the SessionWorkModel contract foundation. The contract is validated for the initial supported semantic fields while milestone, blocker, approach-change, progress, validation, and architecture semantics remain gated.
          Acceptance criteria: Expose a public SessionWorkModel read contract through ProvenanceEngineClient.; Compose deterministic factual session projection with active semantic inference records.; Preserve factual and semantic provenance, revision metadata, unknown states, and semantic-message separation.
        - **Continuous presentation learning** (`continuous_presentation_learning`) - slice; status: planned; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: semantic understanding; layer: inference session work projections; execution: planned / Shared; parallelism: safe; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `clickable_semantic_explanation_ui`, `presentation_language_calibration_corpus`
          Expected contract domains: `presentation_feedback_events`, `semantic_message_calibration`
          Expected code areas: `Sources/ProvenanceEngineCore`, `bmux semantic feedback surfaces`
          Likely conflict domains: `presentation_feedback_events`, `semantic_message_calibration`
          Contract dependencies: `semantic_explanation_provenance`, `presentation_language_corpus`
          Worktree required: true
          Gate `explanation_ui_validated`: requires `clickable_semantic_explanation_ui` maturity validated; reason: Presentation learning needs validated explanation affordances and feedback capture before wording examples are durable.
          Gate `calibration_corpus_validated`: requires `presentation_language_calibration_corpus` maturity validated; reason: Presentation learning needs a validated corpus before feedback changes policy.
        - **Presentation language calibration corpus** (`presentation_language_calibration_corpus`) - slice; status: planned; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: semantic understanding; layer: inference session work projections; execution: planned / Provenance Engine; parallelism: safe; delivery: proposed; acceptance: proposed; maturity: captured
          Depends on: `first_semantic_session_inferences`
          Parallel with: `human_readable_semantic_messaging`
          Expected contract domains: `presentation_language_corpus`, `semantic_message_calibration`
          Expected code areas: `Tests/ProvenanceEngineTests`, `docs/session-work-model.md`, `calibration fixtures`
          Likely conflict domains: `presentation_language_corpus`, `semantic_message_calibration`
          Contract dependencies: `semantic_session_inferences`
          Worktree required: true
          Conflict note: Safe with human-readable messaging only when corpus edits do not change the semantic message contract.
    - **Three-view Coding Session Experience** (`three_view_coding_session_experience`) - phase; status: active; owner: Bmux; repositories: Bmux, Provenance Engine; concept: semantic understanding; layer: consumer presentation; execution: current / Bmux; parallelism: safe
      Depends on: `factual_projection_consumer_shape_followup`
      Rationale: Make the three distinct user-facing views durable in Project Truth: Native preserves provider-native fidelity, Terminal is the bmux React live interaction surface, and Session is a separate React smart summary surface backed by PE factual and semantic models.
      - **Coding Session View Surfaces** (`coding_session_view_surfaces`) - milestone; status: active; owner: Bmux; repositories: Bmux, Provenance Engine; concept: semantic understanding; layer: consumer presentation; execution: current / Bmux; parallelism: safe
        Rationale: Groups bmux-owned presentation and navigation work that keeps Native, Terminal, and Session as separate views over one underlying coding-agent session identity.
        - **Factual agent session view** (`factual_agent_session_view`) - slice; status: implemented; owner: Bmux; repositories: Bmux, Provenance Engine; concept: evidence and factual state; layer: consumer presentation; execution: complete / Bmux; parallelism: conditional; delivery: merged; acceptance: implemented
          Depends on: `factual_projection_consumer_shape_followup`
          Enables: `react_smart_session_foundation`
          Expected contract domains: `factual_session_projection`, `bmux_factual_session_view`
          Expected code areas: `Sources/Panels/AgentSessionFactualProjectionView.swift`, `Sources/Panels/TerminalPanelView.swift`, `Sources/WorkProvenance/AgentSessionFactualProjectionStore.swift`, `future React Smart Session factual data bridge`, `bmux factual projection consumers`
          Likely conflict domains: `bmux_factual_session_view`, `bmux_panel_ui`, `factual_session_projection_consumer`
          Contract dependencies: `factual_session_projection`, `deterministic_current_state_api`
          Worktree required: true
          Conflict note: Merged bmux PR #49 preserves factual Swift/native Session UI only. Treat it as factual consumer groundwork and diagnostic scaffolding, not the final React Smart Session product.
          Execution notes: PR #49 is factual-only Swift/native UI and should not be counted as satisfying React Smart Session or clickable semantic explanation behavior.
          Evidence: BrianBusby/bmux@6fe54d5411fe, BrianBusby/bmux@1c1281d7b58d, BrianBusby/bmux#49 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Records the completed bmux factual Session view work as a prerequisite PE factual-projection consumer. The native view is useful inspection/debug scaffolding and data-access foundation, but the intended user-facing Smart Session surface is React and remains separate from the React Terminal transcript/live interaction surface.
        - **Shared-session Chat and permanent Terminal** (`shared_session_chat`) - slice; status: implemented; owner: Bmux; repositories: Bmux; concept: execution telemetry; layer: consumer presentation; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: under observation; maturity: validated
          Worktree required: true
          Execution notes: Delivery is recorded by merged PR 139, which contains the exact head of PR 126; PR 126 was closed after ancestry verification. User authorized Chat-first startup from a plain idle local shell. Build 699 dogfood exposed an ordinary-CLI repository-launch gap. Configured repository and new-tab Codex launches now reserve a shared host before mounting the placeholder terminal, retain the existing logical surface/tab/canvas identity, and show localized loading. Literal supported launch options and per-workspace/surface environment are preserved. Setup, compound/resume commands, custom PATH and existing-terminal input retain shell behavior. Native build 700 verified actual bmux and companycam-mobile repository-menu launches, including a launch from Terminal mode, first Chat-only prompts, completed responses, Terminal click/typing, return to the same conversation, and latest-prompt card footer reconciliation. Configured new-tab selection/canvas behavior is covered by focused native tests; its GUI path is not configured in the current user menu. The shared connected-session path creates a new terminal; existing ordinary CLI sessions remain intact and offer explicit connected-session launch. Renderer-owned visibility restores Terminal focus after Chat teardown. New ChatGPT sessions preserve valid configured models and use the connected client catalog default when a saved model is unavailable, without writing user configuration. Chat removes Interact in Terminal and Send buttons; Enter queues a prompt, with Shift+Enter and composition retained. Both bundled React consumers are regenerated. Native build 698 verified fresh Chat startup, Shift+Enter, Enter submission, completed ChatGPT inference at the default model with inherited xhigh effort, Terminal click and typing, and return to the same conversation. Broader recovery and user dogfood remain open. Queue delivery and expected-turn steering retain their verified transport boundary; structured interruption remains disabled. Fresh startup, recovery and navigation remain under dogfood observation. Builds use a new isolated tag without replacing currently used builds.
          Evidence: BrianBusby/bmux@afbc2082d2e8, BrianBusby/bmux@ce17e9888a6d, BrianBusby/bmux#116 by [BrianBusby](https://github.com/BrianBusby), BrianBusby/bmux#139 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Preserve the original PTY and reuse transcript observation for Chat. Ordinary Codex 0.154.0 attachment via app-server proxy failed because no control socket exists; submit, steer, queue, interrupt, approvals, questions and settings remain gated. See docs/product/shared-session-control-decision.md. Read-only native UI, late output, view continuity and raw-terminal interruption were exercised; A separate new shared-host TUI probe accepted a second-client prompt but failed expected-turn interruption; an old turn ID interrupted a newer turn in Codex 0.154.0. New shared-host queue and expected-turn steering retain live native transport proof and automated ownership/delivery tests. Chat starts a new connected session automatically only from an idle unassociated local shell; ordinary sessions use explicit launch. Terminal focus and startup recovery have behavior-level regressions; broader recovery acceptance remains open. Shared-host interrupt remains disabled. Codex turn states use explicit provider events. Older-history paging, broader recovery acceptance and shared controls remain open. This does not complete React Chat productization or three-view control acceptance.
        - **React Chat live interaction productization** (`react_terminal_productization`) - slice; status: planned; owner: Bmux; repositories: Bmux; concept: execution telemetry; layer: consumer presentation; execution: planned / Bmux; parallelism: safe; delivery: proposed; acceptance: proposed; maturity: captured
          Enables: `three_view_session_navigation`
          Expected contract domains: `agent_chat_live_event_schema`, `provider_runtime_identity`, `native_webview_surface_lifecycle`
          Expected code areas: `agent-chat`, `Sources/Panels/AgentSessionWebRenderer.swift`, `Sources/Panels/AgentSessionWebRendererCoordinator.swift`, `Sources/Panels/AgentSessionPanel.swift`, `Sources/Panels/BrowserPanelView.swift`
          Likely conflict domains: `agent_chat_surface_lifecycle`, `provider_runtime_controls`, `browser_surface_integration`
          Contract dependencies: `codex_app_server_live_events`, `bmux_browser_surface_hosting`
          Worktree required: true
          Conflict note: Can proceed in parallel with PE semantic work when it remains focused on live interaction, provider controls, runtime identity, and surface lifecycle rather than Smart Session inference.
          Rationale: Productize the existing agent-chat React surface as bmux's Chat view for live conversation, streaming, tool lifecycle, controls, interrupts, and provider-normalized interaction. It must not become the Smart Session semantic summary surface or duplicate PE inference.
        - **React Smart Session foundation** (`react_smart_session_foundation`) - slice; status: implemented; owner: Bmux; repositories: Bmux, Provenance Engine; concept: semantic understanding; layer: consumer presentation; execution: complete / Bmux; parallelism: conditional; delivery: merged; acceptance: under observation; maturity: validated
          Depends on: `factual_agent_session_view`, `human_readable_semantic_messaging`
          Enables: `clickable_semantic_explanation_ui`, `react_smart_session_initial_work_model_consumer`, `react_smart_session_work_model_consumer`, `three_view_session_navigation`
          Expected contract domains: `factual_session_projection`, `semantic_message_contract`, `react_smart_session_data_bridge`
          Expected code areas: `agent-chat shared React shell and primitives`, `React Smart Session surface`, `Sources/Panels/AgentSessionPanel.swift`, `Sources/WorkProvenance`, `docs/provenance-integration.md`
          Likely conflict domains: `react_session_presentation`, `factual_session_projection_consumer`, `semantic_message_consumer`
          Contract dependencies: `factual_session_projection`, `semantic_message_contract`, `bmux_panel_surface_identity`
          Worktree required: true
          Conflict note: Start after factual Session UI lands so the React surface can reuse proven factual consumer shape. Keep the presentation summary-oriented and PE-backed rather than transcript-oriented.
          Evidence: BrianBusby/bmux@1a9f01708b55, BrianBusby/bmux@5b43656e0047, BrianBusby/bmux#56 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Establish a separate React Session surface that consumes PE factual projections and existing semantic messages through a typed revision-safe bridge. This foundation must not infer session meaning from raw provider events inside bmux and must not define the future PE-owned SessionWorkModel contract.
          Acceptance reason: PR #56 merged the React Smart Session foundation delivery. Acceptance remains under observation after PR #58 validated the first SessionWorkModel-backed consumer path.
        - **React Smart Session initial SessionWorkModel consumer** (`react_smart_session_initial_work_model_consumer`) - slice; status: implemented; owner: Bmux; repositories: Bmux, Provenance Engine; concept: structured work understanding; layer: consumer presentation; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: under observation; maturity: validated
          Depends on: `react_smart_session_foundation`, `session_work_model_contract_foundation`
          Enables: `react_smart_session_work_model_consumer`
          Expected contract domains: `session_work_model_contract`, `react_smart_session_data_bridge`
          Expected code areas: `React Smart Session surface`, `bmux SessionWorkModel client`, `Sources/WorkProvenance`, `Sources/ProvenanceEngineContracts`
          Likely conflict domains: `session_work_model_projection`, `react_session_presentation`, `project_truth_manifest`
          Contract dependencies: `session_work_model_contract`, `react_smart_session_surface_identity`
          Worktree required: true
          Conflict note: This is the narrow first consumer proving SessionWorkModel -> bridge -> React rendering. It must not claim the later milestone/blocker-gated Smart Session consumer complete.
          Evidence: BrianBusby/bmux@000468433cc4, BrianBusby/bmux@335237bf8680, BrianBusby/bmux@60b9635d7f6d, BrianBusby/bmux#58 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Replace the Slice 1 disposable Smart Session bridge composition with the first PE-owned SessionWorkModel consumer path for supported fields only, while leaving milestone, blocker, approach-change, progress, and architecture semantics gated for later work.
          Acceptance reason: PR #58 merged the initial React Smart Session SessionWorkModel consumer for supported intent, activity, phase, factual evidence, revision, and provenance fields. The broader Smart SessionWorkModel consumer remains gated because milestone and blocker/approach-change semantics are still intentionally gated.
        - **React Smart SessionWorkModel consumer** (`react_smart_session_work_model_consumer`) - slice; status: planned; owner: Bmux; repositories: Bmux, Provenance Engine; concept: structured work understanding; layer: consumer presentation; execution: planned / Bmux; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: ready
          Depends on: `react_smart_session_initial_work_model_consumer`, `react_smart_session_foundation`, `session_work_model_contract_foundation`, `milestone_inference`, `blocker_approach_change_semantics`
          Enables: `continuous_presentation_learning`
          Expected contract domains: `session_work_model_contract`, `milestone_semantics`, `blocker_approach_change_semantics`, `semantic_explanation_provenance`
          Expected code areas: `React Smart Session surface`, `bmux SessionWorkModel client`, `Sources/WorkProvenance`, `Sources/ProvenanceEngineContracts`
          Likely conflict domains: `session_work_model_projection`, `react_session_presentation`, `semantic_message_contract`
          Contract dependencies: `session_work_model_contract`, `milestone_semantics`, `semantic_message_contract`
          Worktree required: true
          Conflict note: Wait for PE to own richer progress, blocker, approach-change, and milestone semantics before presenting them as Smart Session truth in bmux.
          Gate `milestone_semantics_validated`: requires `milestone_inference` maturity validated; reason: Smart Session must not present progress or milestone structure until PE milestone semantics are validated.
          Gate `blocker_approach_semantics_validated`: requires `blocker_approach_change_semantics` maturity validated; reason: Smart Session blocker and approach-change presentation must be backed by validated PE semantics.
          Rationale: Consume the PE SessionWorkModel for completed-turn summaries, current-turn state, plan/progress, blockers, approach changes, validations, and richer session-level synthesis once those contracts exist.
        - **Clickable semantic explanation UI** (`clickable_semantic_explanation_ui`) - slice; status: planned; owner: Bmux; repositories: Bmux, Provenance Engine; concept: semantic understanding; layer: consumer presentation; execution: planned / Bmux; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: captured
          Depends on: `react_smart_session_foundation`, `human_readable_semantic_messaging`
          Expected contract domains: `semantic_explanation_provenance`, `bmux_semantic_presentation`
          Expected code areas: `React Smart Session evidence drill-down`, `bmux semantic presentation consumers`, `Sources/ProvenanceEngineContracts`
          Likely conflict domains: `bmux_semantic_presentation`, `semantic_message_contract`
          Contract dependencies: `semantic_message_contract`, `session_work_model_presentation`
          Worktree required: true
          Rationale: Add clickable/expandable explanations inside the React Smart Session surface after the summary surface exists, preserving provenance boundaries between observed evidence, deterministic projection, semantic interpretation, and presentation text.
        - **Three-view session navigation** (`three_view_session_navigation`) - slice; status: planned; owner: Bmux; repositories: Bmux, Provenance Engine; concept: semantic understanding; layer: consumer presentation; execution: planned / Bmux; parallelism: conditional; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `react_terminal_productization`, `react_smart_session_foundation`
          Expected contract domains: `provider_thread_identity`, `bmux_session_identity`, `worktree_identity`, `surface_restore_state`
          Expected code areas: `Sources/Panels/AgentSessionPanel.swift`, `Sources/Panels/TerminalPanelView.swift`, `Sources/Panels/AgentSessionWebRenderer.swift`, `agent-chat`, `bmux surface routing and restoration`
          Likely conflict domains: `session_surface_identity`, `provider_native_terminal_hosting`, `browser_webview_surface_lifecycle`
          Contract dependencies: `react_terminal_surface_identity`, `react_smart_session_surface_identity`, `provider_thread_identity`
          Worktree required: true
          Conflict note: Depends on productized Terminal and Smart Session foundations so switching preserves one underlying agent session instead of creating separate conceptual sessions.
          Gate `terminal_productized`: requires `react_terminal_productization` maturity validated; reason: Three-view navigation should preserve identity across a productized Chat surface, not an unfinished live-interaction direction.
          Rationale: Provide coherent switching among Terminal, Chat, and Session views while preserving provider thread/session identity, working directory/worktree identity, active view restoration, and the provider-native escape hatch.
    - **Structured Work Understanding** (`structured_work_understanding`) - phase; status: planned; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: structured work understanding; layer: inference session work projections; execution: planned / Provenance Engine; parallelism: safe; maturity: ready
      Depends on: `first_semantic_session_inferences`
      - **Milestone Semantics and Relationships** (`semantic_milestone_relationships`) - milestone; status: planned; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: structured work understanding; layer: inference session work projections; execution: planned / Provenance Engine; parallelism: safe; maturity: ready
        - **Milestone inference** (`milestone_inference`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: structured work understanding; layer: inference session work projections; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `first_semantic_session_inferences`, `live_codex_evidence_convergence_correctness`
          Enables: `milestone_to_code_relationships`, `milestone_to_architecture_relationships`
          Expected contract domains: `milestone_semantics`, `session_work_model_milestones`
          Expected code areas: `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineContracts`, `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineSQLite`, `Packages/macOS/ProvenanceEngine/Tests`
          Likely conflict domains: `milestone_semantics`, `session_work_model_projection`
          Contract dependencies: `semantic_session_inferences`
          Worktree required: true
          Execution notes: Milestone inference was delivered by PR #84, merged at 2026-08-30T02:11:31Z with merge commit cd59ec10b27500a4c0dc0954bd1da9f7fed44de8.
          Evidence: BrianBusby/bmux@baa432af4141, BrianBusby/bmux@7c0e7d7eb4af, BrianBusby/bmux@7ec92cde42c4, BrianBusby/bmux@b936f9539d9a, BrianBusby/bmux@cd59ec10b275, BrianBusby/bmux#84 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Add conservative coding-agent milestone semantics from existing accepted plan and prompt evidence without introducing a second inference pipeline, bmux-local semantic logic, raw transcript retention, or external model dependency.
          Acceptance reason: Milestone inference is implemented as a producer-versioned semantic record payload consumed by the existing SessionWorkModel path. The built-in rule materializes plan-derived milestones with explicit identity and state bases, treats bmux-generated plan-step record ids as source-only evidence rather than provider-stable continuity anchors, falls back to a prompt-scoped milestone only when no usable plan exists, validates supported hierarchy links in the payload contract, preserves omission and ambiguity reasons, bounds large plan output, remains idempotent for unchanged semantic content, and keeps milestone interpretation out of factual Current State.
          Acceptance criteria: Expose bounded milestone semantics through existing semantic inference records and SessionWorkModel composition.; Preserve session-scoped milestone identities, reported work state basis, source evidence references, factual projection revisions, producer version, confidence, specificity, and supersession metadata.; Support acyclic parent-child relationships in the payload contract while emitting a flat collection from current structured plan evidence unless hierarchy is explicitly supported.; Keep provider-reported completion distinct from verified correctness, validation, merge, or acceptance.; Preserve uncertainty through unknown states, ambiguity reasons, omission reasons, bounded output, and abstention when supported evidence is insufficient.; Keep semantic milestones above deterministic factual Current State and compatible with existing factual, outcome, related-session, collision, and SDK read APIs.
        - **Blocker and approach-change semantics** (`blocker_approach_change_semantics`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: structured work understanding; layer: inference session work projections; execution: complete / Provenance Engine; parallelism: safe; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `semantic_inference_framework`
          Parallel with: `milestone_inference`
          Expected contract domains: `blocker_semantics`, `approach_change_semantics`
          Expected code areas: `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineContracts`, `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineSQLite`, `Packages/macOS/ProvenanceEngine/Tests`, `Packages/macOS/ProvenanceEngine/docs`
          Likely conflict domains: `blocker_semantics`, `approach_change_semantics`
          Contract dependencies: `semantic_inference_records`
          Worktree required: true
          Conflict note: Safe only if blocker and approach-change records stay independent from milestone hierarchy writes.
          Execution notes: Blocker and approach-change semantics were delivered by PR #85, merged at 2026-08-30T18:46:46Z with merge commit 79d6cd404b98f63a10f6fcc7748a921c3efbf19b.
          Evidence: BrianBusby/bmux@2cc991cae7a7, BrianBusby/bmux@af91d9f09adc, BrianBusby/bmux@b0e34ad6bec4, BrianBusby/bmux@79d6cd404b98, BrianBusby/bmux#85 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Add conservative coding-agent blocker and approach-change semantics from accepted visible statements without introducing a new inference pipeline, bmux-local semantic logic, raw transcript retention, cross-session propagation, or an external model dependency.
          Acceptance reason: Blocker and approach-change semantics are implemented as producer-versioned PE semantic records selected into the existing SessionWorkModel read. The built-in rule consumes only supported explicit visible assistant-output and visible reasoning-summary marker statements, preserves reported-versus-observed basis and source evidence, handles independent blockers, reported resolution/bypass/no-longer-applicable states, recurrence, exact milestone-id links, partial source history, bounded output, supersession, and SDK decoding, and abstains on unsupported command/prose/quote/hypothetical evidence. Validation used synthetic sanitized PE fixtures and the full ProvenanceEngine package suite; no real private session transcript validation is claimed.
          Acceptance criteria: Expose bounded blocker and approach-change semantic records through the existing PE semantic inference framework and SessionWorkModel composition.; Preserve stable session-scoped identities, identity basis, reported state basis, source evidence references, factual projection revisions, producer version, confidence, specificity, source-history completeness, ambiguity, omission, and supersession metadata.; Distinguish reported open, cleared, bypassed, no-longer-applicable, replaced, abandoned, deferred, and failed states without treating command failures, completed turns, successful commands, reordered plans, or clean worktrees as proof.; Link blockers and approach changes to milestones only by exact same-session milestone id, preserving unresolved or unsupported relationships as omissions.; Keep inferred blocker and approach-change semantics above deterministic factual Current State, Turn Outcome, and Session Outcome.; Preserve existing factual reads, milestone inference, related-session awareness, artifact-collision awareness, semantic messages, SDK consumers, restart/rebuild behavior, and old SessionWorkModel decoding.
        - **Milestone-to-code relationships** (`milestone_to_code_relationships`) - slice; status: planned; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: structured work understanding; layer: inference session work projections; execution: planned / Provenance Engine; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: ready
          Depends on: `milestone_inference`, `richer_coding_agent_evidence_foundation`
          Expected contract domains: `milestone_code_relationships`, `file_change_attribution`
          Expected code areas: `Sources/ProvenanceEngineCore`, `Sources/ProvenanceEngineContracts`, `Tests/ProvenanceEngineTests`
          Likely conflict domains: `milestone_relationships`, `file_change_attribution`
          Contract dependencies: `milestone_semantics`, `richer_coding_agent_evidence`
          Worktree required: true
          Gate `milestone_semantics_validated`: requires `milestone_inference` maturity validated; reason: Code relationships need validated milestone identity and hierarchy before attribution can be trusted.
    - **Architecture Understanding** (`architecture_understanding`) - phase; status: planned; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: architecture understanding; layer: inference session work projections; execution: planned / Provenance Engine; parallelism: safe; maturity: gated
      Depends on: `first_semantic_session_inferences`
      Gate `milestone_code_relationships_validated`: requires `milestone_to_code_relationships` maturity validated; reason: Architecture understanding should build after milestone-to-code relationships can anchor architecture claims to real work evidence.
      - **Scoped Architecture Understanding** (`scoped_architecture_understanding`) - milestone; status: planned; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: architecture understanding; layer: inference session work projections; execution: planned / Provenance Engine; parallelism: serial; maturity: gated
        - **Scoped architecture projection** (`scoped_architecture_projection`) - slice; status: planned; owner: Provenance Engine; repositories: Provenance Engine; concept: architecture understanding; layer: inference session work projections; execution: planned / Provenance Engine; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `first_semantic_session_inferences`, `milestone_to_code_relationships`
          Enables: `milestone_to_architecture_relationships`
          Expected contract domains: `scoped_architecture_projection`, `architecture_evidence_relationships`
          Expected code areas: `Sources/ProvenanceEngineCore`, `Sources/ProvenanceEngineContracts`, `Tests/ProvenanceEngineTests`
          Likely conflict domains: `scoped_architecture_projection`, `architecture_relationships`
          Contract dependencies: `semantic_session_inferences`, `file_change_attribution`
          Worktree required: true
          Gate `milestone_code_relationships_validated`: requires `milestone_to_code_relationships` maturity validated; reason: Scoped architecture projection should be designed against validated milestone-to-code evidence relationships.
        - **Milestone-to-architecture relationships** (`milestone_to_architecture_relationships`) - slice; status: planned; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: architecture understanding; layer: inference session work projections; execution: planned / Provenance Engine; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `scoped_architecture_projection`, `milestone_inference`
          Expected contract domains: `milestone_architecture_relationships`, `scoped_architecture_projection`
          Expected code areas: `Sources/ProvenanceEngineCore`, `Tests/ProvenanceEngineTests`
          Likely conflict domains: `milestone_relationships`, `architecture_relationships`
          Contract dependencies: `scoped_architecture_projection`, `milestone_semantics`
          Worktree required: true
          Gate `scoped_architecture_validated`: requires `scoped_architecture_projection` maturity validated; reason: Milestone-to-architecture links require validated scoped architecture projections.
          Gate `milestone_semantics_validated`: requires `milestone_inference` maturity validated; reason: Milestone-to-architecture links require validated milestone identity and hierarchy.
    - **Durable Knowledge** (`durable_knowledge`) - phase; status: deferred; owner: Provenance Engine; repositories: Provenance Engine; concept: durable knowledge; layer: knowledge compiler; execution: deferred / Provenance Engine; parallelism: serial; maturity: gated
      Depends on: `milestone_to_code_relationships`, `milestone_to_architecture_relationships`
      Expected contract domains: `knowledge_compiler_outputs`, `retrieval_context_packages`
      Expected code areas: `Sources/ProvenanceEngineCore`, `Sources/ProvenanceEngineContracts`, `Tests/ProvenanceEngineTests`, `docs/reference-architecture.md`
      Likely conflict domains: `knowledge_compiler`, `retrieval_contracts`
      Contract dependencies: `milestone_code_relationships`, `milestone_architecture_relationships`
      Worktree required: true
      Gate `milestone_code_relationships_validated`: requires `milestone_to_code_relationships` maturity validated; reason: Durable knowledge compilation depends on validated milestone-to-code evidence relationships.
      Gate `milestone_architecture_relationships_validated`: requires `milestone_to_architecture_relationships` maturity validated; reason: Durable knowledge compilation depends on validated milestone-to-architecture relationships.
      - **Knowledge Compiler and Validation** (`knowledge_compiler_later`) - milestone; status: deferred; owner: Provenance Engine; repositories: Provenance Engine; concept: durable knowledge; layer: knowledge compiler; execution: deferred / Provenance Engine; parallelism: serial; maturity: gated
        - **Local Knowledge Compiler** (`knowledge_compiler_outcomes`) - slice; status: deferred; owner: Provenance Engine; repositories: Provenance Engine; concept: durable knowledge; layer: knowledge compiler; execution: deferred / Provenance Engine; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `milestone_to_code_relationships`, `milestone_to_architecture_relationships`
          Gate `milestone_code_relationships_validated`: requires `milestone_to_code_relationships` maturity validated; reason: The compiler should consume validated milestone-to-code relationships rather than infer from branch existence.
          Gate `milestone_architecture_relationships_validated`: requires `milestone_to_architecture_relationships` maturity validated; reason: The compiler should consume validated milestone-to-architecture relationships before producing reusable knowledge.
          Rationale: Durable Knowledge Compiler artifacts remain intentionally later than live session evidence, inference, milestone-code relationships, and architecture projection validation.
        - **Validate compiled knowledge usefulness** (`compiled_knowledge_validation`) - slice; status: deferred; owner: Provenance Engine; repositories: Provenance Engine; concept: durable knowledge; layer: knowledge compiler; execution: deferred / Provenance Engine; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `knowledge_compiler_outcomes`
          Gate `compiler_implementation_available`: requires `knowledge_compiler_outcomes` maturity active; reason: Usefulness validation needs real compiler output to evaluate.
          Rationale: Validate that compiler output is useful, evidence-linked, rebuildable, and scoped before retrieval designs depend on it.
      - **Evidence-Aware Retrieval** (`evidence_aware_retrieval`) - milestone; status: deferred; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: retrieval; layer: retrieval engine; execution: deferred / Provenance Engine; parallelism: serial; maturity: gated
        - **Evidence-aware knowledge retrieval** (`evidence_aware_knowledge_retrieval`) - slice; status: deferred; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: retrieval; layer: retrieval engine; execution: deferred / Provenance Engine; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `compiled_knowledge_validation`
          Gate `compiled_knowledge_validated`: requires `knowledge_compiler_outcomes` maturity validated; reason: Retrieval should be designed against real useful compiled knowledge.
          Gate `compiler_usefulness_validated`: requires `compiled_knowledge_validation` maturity validated; reason: Retrieval should wait until compiled-knowledge usefulness has been observed.
          Rationale: Evidence-aware retrieval remains gated until Knowledge Compiler output and its usefulness are validated.
        - **Validate context effectiveness** (`validate_context_effectiveness`) - slice; status: deferred; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: retrieval; layer: retrieval engine; execution: deferred / Provenance Engine; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `evidence_aware_knowledge_retrieval`
          Gate `retrieval_implementation_available`: requires `evidence_aware_knowledge_retrieval` maturity active; reason: Context effectiveness validation needs a retrieval implementation to measure.
          Rationale: Validate that retrieved context reduces rediscovery and preserves citation quality before specialist-agent work depends on it.
      - **PE-Backed Agents and Shared Knowledge** (`pe_agent_shared_knowledge`) - milestone; status: deferred; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: shared evidence; layer: knowledge store; execution: deferred / Provenance Engine; parallelism: serial; maturity: gated
        - **PE-backed specialist agent** (`pe_backed_specialist_agent`) - slice; status: deferred; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: deployment; layer: retrieval engine; execution: deferred / Provenance Engine; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `validate_context_effectiveness`
          Gate `context_effectiveness_validated`: requires `validate_context_effectiveness` maturity validated; reason: Specialist agents should use retrieval only after context effectiveness has been validated.
          Rationale: Specialist-agent behavior remains future work until retrieval quality is validated and evidence boundaries are proven.
        - **Shared knowledge** (`shared_knowledge`) - slice; status: deferred; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: shared evidence; layer: knowledge store; execution: deferred / Provenance Engine; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `pe_backed_specialist_agent`
          Gate `specialist_agent_validated`: requires `pe_backed_specialist_agent` maturity validated; reason: Shared knowledge should wait until PE-backed specialist-agent consumption proves the local retrieval path.
          Rationale: Shared knowledge remains a later capability and must not be inferred from local architecture documentation alone.
        - **Shared retrieval** (`shared_retrieval`) - slice; status: deferred; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: retrieval; layer: retrieval engine; execution: deferred / Provenance Engine; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `shared_knowledge`
          Gate `shared_knowledge_validated`: requires `shared_knowledge` maturity validated; reason: Shared retrieval requires validated shared-knowledge storage and evidence boundaries.
          Rationale: Shared retrieval is gated behind validated shared knowledge.
        - **Curated training corpus** (`curated_training_corpus`) - slice; status: deferred; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: durable knowledge; layer: knowledge store; execution: deferred / Provenance Engine; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `pe_backed_specialist_agent`
          Gate `specialist_agent_validated`: requires `pe_backed_specialist_agent` maturity validated; reason: Training corpus curation should wait for validated PE-backed specialist-agent behavior and evidence selection.
          Rationale: PE-derived training remains captured as a future capability and is not authorized for implementation in this governance slice.
        - **PE-trained behavior layer** (`pe_trained_behavior_layer`) - slice; status: deferred; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: deployment; layer: retrieval engine; execution: deferred / Provenance Engine; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `curated_training_corpus`
          Gate `training_corpus_validated`: requires `curated_training_corpus` maturity validated; reason: PE-trained behavior requires a validated, curated, evidence-safe corpus first.
          Rationale: Model or behavior training is a future capability and remains gated behind corpus validation.
        - **Organization-specific engineering intelligence** (`organization_specific_engineering_intelligence`) - slice; status: deferred; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: deployment; layer: retrieval engine; execution: deferred / Provenance Engine; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `shared_retrieval`, `pe_trained_behavior_layer`
          Gate `shared_retrieval_validated`: requires `shared_retrieval` maturity validated; reason: Organization-specific intelligence requires validated shared retrieval.
          Gate `trained_behavior_validated`: requires `pe_trained_behavior_layer` maturity validated; reason: Organization-specific intelligence should only combine with PE-trained behavior after that layer is validated.
          Rationale: Organization-scale intelligence is the downstream convergence point and remains gated by both shared retrieval and PE-derived behavior validation.
  - **Cross-Session Work Awareness** (`cross_session_work_awareness`) - program; status: active; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: semantic understanding; layer: inference session work projections; execution: current / Shared; parallelism: conditional; maturity: active
    Depends on: `session_work_model_contract_foundation`, `session_outcome_aggregation`
    Expected contract domains: `cross_session_relationships`, `related_session_briefs`, `session_outcome_projection`, `factual_semantic_provenance`
    Expected code areas: `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineContracts`, `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineSQLite`, `Packages/macOS/ProvenanceEngine/Tests`, `bmux cross-session presentation consumers`, `docs/planning/cross-session-work-awareness.md`
    Likely conflict domains: `session_work_model_projection`, `related_session_contract`, `project_truth_manifest`, `docs/generated`
    Contract dependencies: `session_work_model_contract`, `session_outcome_projection`, `semantic_inference_records`, `provider_runtime_identity`
    Worktree required: true
    Conflict note: Cross-session awareness must stay PE-owned for durable relationships and read models. bmux may present or ask for bounded results, but must not infer a separate semantic cross-session model from raw provider output.
    Rationale: Capture the long-term cross-session working-memory capability so related coding-agent sessions can discover bounded evidence-backed work state, relationships, blockers, artifacts, and outcomes without sharing raw transcripts or automatically injecting context.
    - **Cross-Session Awareness Read Models** (`cross_session_awareness_read_models`) - phase; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: semantic understanding; layer: inference session work projections; execution: complete / Provenance Engine; parallelism: serial; maturity: validated
      Depends on: `session_work_model_contract_foundation`, `session_outcome_aggregation`
      Rationale: Group PE-owned read models that derive related-session briefs from durable evidence and validated semantic records.
      - **Related Session Awareness Foundation** (`related_session_awareness_foundation`) - milestone; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: semantic understanding; layer: inference session work projections; execution: complete / Provenance Engine; parallelism: serial; maturity: validated
        Depends on: `session_work_model_contract_foundation`, `session_outcome_aggregation`
        Rationale: First milestone for deterministic related-session discovery and bounded PE-owned brief contracts.
        - **Cross-session work awareness foundation** (`cross_session_work_awareness_foundation`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: semantic understanding; layer: inference session work projections; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `session_work_model_contract_foundation`, `session_outcome_aggregation`, `richer_coding_agent_evidence_foundation`
          Enables: `rich_cross_session_work_state_semantics`, `cross_session_artifact_collision_awareness`, `agent_accessible_cross_session_retrieval`
          Expected contract domains: `related_session_read_contract`, `related_session_reasons`, `relationship_freshness_revisions`, `factual_semantic_provenance`
          Expected code areas: `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineContracts`, `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineSQLite`, `Packages/macOS/ProvenanceEngine/Tests/ProvenanceEngineSQLiteTests`, `Packages/macOS/ProvenanceEngine/Tests/ProvenanceEngineSDKTests`, `docs/planning/cross-session-work-awareness.md`
          Likely conflict domains: `related_session_contract`, `session_work_model_projection`, `factual_session_projection_contract`, `project_truth_manifest`
          Contract dependencies: `session_work_model_contract`, `session_outcome_projection`, `richer_coding_agent_evidence`, `deterministic_current_state_api`
          Worktree required: true
          Conflict note: Slice 1 is read-only. It derives deterministic relationships from existing session, worktree, repository, branch, session-tree, provider identity, external identity, Session Outcome, and SessionWorkModel evidence, and does not introduce coordination policy, prompt injection, whole-transcript sharing, artifact-collision warnings, or speculative milestone/blocker/architecture inference.
          Evidence: BrianBusby/bmux@2ec30211c5ce, BrianBusby/bmux@629ba10768fc, BrianBusby/bmux#80 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: First implementation slice for deterministic related-session discovery and bounded PE-owned briefs over active or recent coding-agent sessions.
          Acceptance reason: Cross-session work awareness foundation is implemented as a schema-v23 PE read contract and SQLite projection. `relatedSessions(...)` returns bounded deterministic briefs with same-repository, same-worktree, same-branch, session-tree, provider-identity, external-identity, and shared changed-artifact relationship reasons; compact Session Outcome facts; exact Session Outcome and SessionWorkModel revision metadata; freshness/source-watermark metadata; and explicit availability/completeness states. The slice remains below richer cross-session semantics, collision awareness, explicit agent retrieval, bmux presentation, prompt/context injection, and Knowledge Compiler integration.
          Acceptance criteria: Expose a PE public read contract for bounded related-session briefs.; Preserve individually inspectable relationship reasons and deterministic ordering.; Keep observed facts, explicit plan evidence, and semantic inference distinguishable.; Return freshness/revision metadata and provenance references without raw transcript sharing.; Preserve exact Session Outcome and SessionWorkModel revision metadata used by every brief.; Keep the slice read-only with no prompt injection, coordination policy, bmux UI, or artifact-collision warning behavior.
      - **Cross-Session Semantics and Collision Awareness** (`cross_session_semantics_and_collisions`) - milestone; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: structured work understanding; layer: inference session work projections; execution: complete / Provenance Engine; parallelism: serial; maturity: validated
        Depends on: `cross_session_work_awareness_foundation`
        Gate `cross_session_foundation_validated`: requires `cross_session_work_awareness_foundation` maturity validated; reason: Richer cross-session semantics and collision explanations should build on a validated related-session foundation.
        Rationale: Adds richer work-state semantics and factual artifact-overlap explanations after the foundational related-session read model is validated.
        - **Rich cross-session work-state semantics** (`rich_cross_session_work_state_semantics`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: structured work understanding; layer: inference session work projections; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `cross_session_work_awareness_foundation`, `milestone_inference`, `blocker_approach_change_semantics`
          Enables: `agent_accessible_cross_session_retrieval`
          Expected contract domains: `cross_session_semantic_briefs`, `milestone_semantics`, `blocker_semantics`, `approach_change_semantics`
          Expected code areas: `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineContracts`, `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineSQLite`, `Packages/macOS/ProvenanceEngine/Tests`
          Likely conflict domains: `session_work_model_projection`, `milestone_semantics`, `blocker_semantics`
          Contract dependencies: `related_session_read_contract`, `milestone_semantics`, `semantic_inference_records`
          Worktree required: true
          Execution notes: Rich cross-session work-state semantics were delivered by PR #87, merged at 2026-08-31T05:44:25Z with merge commit adf55adb8a81f77a5b07e8fd129ad0d9cce2e149. Gates were satisfied because cross_session_work_awareness_foundation, milestone_inference, and blocker_approach_change_semantics were already implemented with capability_maturity validated and merged delivery evidence. Foreground review findings around unknown semantic availability and public helper scope were addressed before merge.
          Gate `cross_session_foundation_validated`: requires `cross_session_work_awareness_foundation` maturity validated; reason: Rich cross-session briefs should build on a validated deterministic relationship/read foundation.
          Gate `milestone_semantics_validated`: requires `milestone_inference` maturity validated; reason: Cross-session milestone identity and hierarchy must come from validated PE milestone semantics.
          Gate `blocker_approach_semantics_validated`: requires `blocker_approach_change_semantics` maturity validated; reason: Cross-session blockers, failed attempts, and approach changes must be backed by validated PE semantic records.
          Evidence: BrianBusby/bmux@335d71518f94, BrianBusby/bmux@6022f6499f6a, BrianBusby/bmux@6936c97540ba, BrianBusby/bmux@adf55adb8a81, BrianBusby/bmux#87 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Add richer validated semantic information to related-session briefs only after PE owns the underlying milestone, blocker, validation, and approach-change semantics.
          Acceptance reason: Rich cross-session work-state semantics is implemented and merged through PR #87. Related-session rule version 2 carries existing SessionWorkModel milestones, blockers, approach changes, thread/turn intent, current activity, and session phase with source-session scope, semantic record identity, bounded payloads, evidence references, producer metadata, supporting factual revision, supersession metadata, explicit unknown/unavailable/partial availability, and deterministic content revision behavior. Validation used synthetic sanitized multi-session fixtures, public SDK reads, restart/rebuild and historical-revision coverage, focused related-session/blocker/approach suites, the full ProvenanceEngine package suite, foreground Codex review, and Project Truth gates. Agent-accessible retrieval is not selected or implemented by this slice.
          Acceptance criteria: Related-session public SDK reads carry supported SessionWorkModel milestones, blockers, and approach changes for related sessions with original semantic records, evidence references, producer/version, confidence, specificity, source-session attribution, and factual revision metadata intact.; Reported blocker transitions, approach replacements, supersession, semantic-only updates, late or corrected evidence, restart, and projection rebuild update related-session briefs and revisions according to the documented content-versus-freshness contract.; Same-named milestones or repeated session-scoped semantic ids from different sessions remain distinct, and one session's claims never clear, resolve, or supersede another session's blockers or approach history.; Partial history, unavailable semantic records, stale evidence, bounded omissions, and unknown older-model fields remain explicitly distinguishable from empty, complete, or resolved work state after encoding and decoding.; Large semantic payloads are bounded deterministically with omission reasons and counts while retained items keep enough provenance to interpret their original source records.; Semantic work-state fields remain separate from factual relationship reasons, Session Outcome, Turn Outcome, factual Current State, artifact-collision facts, prompt injection, coordination policy, and Knowledge Compiler behavior.; A public-read example demonstrates the carried cross-session work state and limitations using sanitized fixture data.
        - **Artifact and change collision awareness** (`cross_session_artifact_collision_awareness`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: structured work understanding; layer: deterministic current state; execution: complete / Provenance Engine; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `cross_session_work_awareness_foundation`, `richer_coding_agent_evidence_foundation`, `factual_session_projection_foundation`
          Enables: `agent_accessible_cross_session_retrieval`, `proactive_bmux_cross_session_awareness`
          Expected contract domains: `cross_session_file_overlap`, `worktree_branch_overlap`, `artifact_collision_explanations`
          Expected code areas: `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineContracts`, `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineSQLite`, `Packages/macOS/ProvenanceEngine/Tests`
          Likely conflict domains: `related_session_contract`, `file_change_attribution`, `current_context_projection`
          Contract dependencies: `related_session_read_contract`, `richer_coding_agent_evidence`, `factual_file_change_evidence`
          Worktree required: true
          Gate `cross_session_foundation_validated`: requires `cross_session_work_awareness_foundation` maturity validated; reason: Collision detection needs validated related-session relationships and bounded explanation semantics.
          Evidence: BrianBusby/bmux@a11e649812f7, BrianBusby/bmux@efaf78b33757, BrianBusby/bmux#82 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Detect and explain possible parallel-work artifact collisions from factual worktree, branch, repository, change-set, and file-change evidence without automatically blocking or mutating another session.
          Acceptance reason: Artifact and change collision awareness is implemented as a schema-v24 PE read contract and SQLite projection. `artifactCollisions(...)` returns bounded exact-path artifact-overlap candidates for a target session and related sessions, with per-session participation, repository/worktree/branch/HEAD boundary comparison, temporal overlap state, freshness and stale classification, completeness metadata, Session Outcome and related-session projection revision references, accepted evidence references, stable ordering, bounded exclusions, and deterministic revision persistence. The slice remains a factual possible-collision read only: rename identity is unsupported without accepted deterministic evidence, similar paths do not collide, same relative paths in different repositories are excluded, and no semantic compatibility judgment, coordination policy, prompt injection, raw transcript sharing, bmux UI, proactive notification, retrieval integration, or Knowledge Compiler behavior is added.
          Acceptance criteria: Expose a PE public read contract for bounded artifact-collision awareness.; Detect exact normalized path overlaps only inside shared repository identity.; Preserve per-session participation, Session Outcome revisions, related-session projection revision metadata, and evidence references.; Report repository, worktree, branch, HEAD, temporal, freshness, and completeness boundaries deterministically.; Handle duplicate, late, corrected, and out-of-order evidence through revisioned deterministic projection semantics.; Keep rename identity unsupported unless accepted evidence can establish it deterministically.; Preserve factuality and non-coordination boundaries: no semantic conflict judgment, prompt injection, agent coordination, raw transcript sharing, proactive UI, or Knowledge Compiler behavior.
    - **Cross-Session Retrieval and Context** (`cross_session_awareness_retrieval_and_context`) - phase; status: active; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: retrieval; layer: retrieval engine; execution: current / Shared; parallelism: serial; maturity: active
      Depends on: `cross_session_work_awareness_foundation`
      Gate `cross_session_foundation_validated`: requires `cross_session_work_awareness_foundation` maturity validated; reason: Retrieval and context behavior should wait for a validated related-session read model.
      Rationale: Groups explicit agent retrieval, bmux presentation, and later measured context assembly over cross-session awareness.
      - **Cross-Session Retrieval and Presentation** (`cross_session_retrieval_and_presentation`) - milestone; status: active; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: retrieval; layer: retrieval engine; execution: current / Shared; parallelism: serial; maturity: active
        Depends on: `rich_cross_session_work_state_semantics`, `cross_session_artifact_collision_awareness`
        Gate `cross_session_semantics_validated`: requires `rich_cross_session_work_state_semantics` maturity validated; reason: Retrieval and presentation should use validated semantic brief fields for blockers, decisions, and outcomes.
        Gate `artifact_collision_awareness_validated`: requires `cross_session_artifact_collision_awareness` maturity validated; reason: Retrieval and presentation should use validated artifact collision explanations before surfacing file-overlap claims.
        Rationale: Makes cross-session awareness accessible to agents and bmux only after the relationship and brief semantics prove reliable.
        - **Agent-accessible cross-session retrieval** (`agent_accessible_cross_session_retrieval`) - slice; status: implemented; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: retrieval; layer: retrieval engine; execution: complete / Shared; parallelism: serial; delivery: merged; acceptance: accepted; maturity: validated
          Depends on: `cross_session_work_awareness_foundation`, `rich_cross_session_work_state_semantics`, `cross_session_artifact_collision_awareness`
          Enables: `proactive_bmux_cross_session_awareness`, `cross_session_context_assembly_experiment`, `knowledge_compiler_cross_session_bridge`
          Expected contract domains: `cross_session_agent_query`, `bounded_evidence_backed_retrieval`, `related_session_briefs`
          Expected code areas: `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineContracts`, `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineSQLite`, `bmux agent retrieval integration points`, `docs/planning/cross-session-work-awareness.md`
          Likely conflict domains: `retrieval_contracts`, `related_session_contract`, `bmux_context_assembly`
          Contract dependencies: `related_session_read_contract`, `cross_session_semantic_briefs`, `artifact_collision_explanations`
          Worktree required: true
          Execution notes: Implemented after PR #87 merged and Project Truth validated rich_cross_session_work_state_semantics. Scope is explicit bounded agent-facing CLI retrieval over existing PE related-session and artifact-collision read contracts; no prompt injection, proactive UI, coordination policy, arbitrary file-history search, or new inference layer is in scope. Local validation covered focused bmux-unit CLI dispatch, the full PE package suite, no-socket help, localization, tagged build 509, and an isolated two-session demo.
          Gate `cross_session_foundation_validated`: requires `cross_session_work_awareness_foundation` maturity validated; reason: Agents should query cross-session state only after the relationship/read model is validated.
          Gate `cross_session_semantics_validated`: requires `rich_cross_session_work_state_semantics` maturity validated; reason: Agent questions about blockers, decisions, failed approaches, and validation require validated semantic brief fields.
          Gate `artifact_collision_awareness_validated`: requires `cross_session_artifact_collision_awareness` maturity validated; reason: Agent questions about file or component collisions need validated artifact-overlap explanations.
          Evidence: BrianBusby/bmux@6be29aaa60ff, BrianBusby/bmux@5db53927906a, BrianBusby/bmux#88 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Provide explicit bounded agent queries over PE-owned cross-session state instead of blindly injecting historical context or exposing full transcripts.
          Acceptance reason: Implemented as two explicit `bmux provenance sessions` retrieval operations backed by public PE `relatedSessions(...)` and `artifactCollisions(...)` reads. The commands require explicit PE session ids, accept explicit databases without a live app socket, enforce finite limits and timestamp/path validation, preserve exact revision reads and missing/empty/partial distinctions, render compact localized text, emit stable JSON, document the target-session changed-artifact collision limitation, and include deterministic fixtures plus a reproducible two-session demo. PR #88 merged as `5db53927906a83677e1bebbc2f04680af10b5055` after its review findings were resolved.
          Acceptance criteria: Expose explicit agent retrieval CLI commands over existing PE related-session and artifact-collision reads.; Require explicit PE session ids and selected local databases; do not infer from focus or require a live app socket.; Support bounded limits, recent-time filters, exact historical revisions, artifact-path filters, stale classification, and clear malformed-argument failures.; Preserve JSON contract fields for relationship reasons, repository/worktree/branch/HEAD boundaries, semantic claims, evidence references, revisions, freshness, completeness, stale/partial states, and omissions.; Preserve the collision limitation that discovery starts from the target session's recorded changed artifacts and never treats same-path different-repository work as a collision.; Keep the reads workflow-neutral: no ingestion, mutation, prompt/context injection, notification, raw transcript sharing, or unrelated secret access.; Verify through real command dispatch, deterministic PE fixtures, no-socket help, documentation, localization, and a reproducible two-session demonstration.
        - **Proactive bmux cross-session awareness** (`proactive_bmux_cross_session_awareness`) - slice; status: implemented; owner: Bmux; repositories: Bmux, Provenance Engine; concept: semantic understanding; layer: consumer presentation; execution: complete / Bmux; parallelism: serial; delivery: merged; acceptance: implemented; maturity: validated
          Depends on: `agent_accessible_cross_session_retrieval`, `cross_session_artifact_collision_awareness`
          Expected contract domains: `cross_session_notifications`, `bmux_cross_session_presentation`
          Expected code areas: `bmux notification surfaces`, `React Smart Session surface`, `bmux provenance consumers`
          Likely conflict domains: `bmux_session_presentation`, `notification_policy`, `context_assembly_policy`
          Contract dependencies: `cross_session_agent_query`, `artifact_collision_explanations`
          Worktree required: true
          Execution notes: Implemented as bounded related-session and possible artifact-collision presentation inside the existing React Smart Session refresh. It does not inject agent context, notify outside the Session surface, block work, coordinate agents, or share transcripts. PR #94 merged at 2026-09-01T19:08:35Z with merge commit 0400109c5ec0678c6e89bff0cc316b661a44f626.
          Gate `cross_session_retrieval_validated`: requires `agent_accessible_cross_session_retrieval` maturity validated; reason: Proactive presentation should depend on observed useful retrieval and relevance behavior.
          Evidence: BrianBusby/bmux@a2b88f2479f4, BrianBusby/bmux@0400109c5ec0, BrianBusby/bmux#94 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Surface especially relevant cross-session changes through bounded Smart Session presentation without silently mutating coding-agent context.
          Acceptance reason: The existing Smart Session refresh path now reads at most five related sessions and five possible collision candidates through PE public contracts and presents their factual boundaries separately from the session's own semantic work model.
          Acceptance criteria: React Smart Session refresh performs bounded PE related-session and artifact-collision reads for the linked PE session.; Presentation preserves relationship reasons, lifecycle/freshness state, normalized artifact paths, collision state, and bounded omission counts.; Failed awareness reads degrade to an explicit unavailable state without hiding the existing Smart Session snapshot.; No prompt injection, external notification, locking, interruption, reassignment, transcript sharing, or coordination policy is added.
      - **Cross-session context assembly experiment** (`cross_session_context_assembly_experiment`) - milestone; status: active; owner: Bmux; repositories: Bmux, Provenance Engine; concept: retrieval; layer: consumer presentation; execution: current / Bmux; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: active
        Depends on: `agent_accessible_cross_session_retrieval`
        Expected contract domains: `context_assembly_policy`, `cross_session_effectiveness_metrics`, `bounded_context_pack`
        Expected code areas: `bmux context assembly`, `bmux agent launch/session orchestration`, `evaluation fixtures`
        Likely conflict domains: `prompt_context_assembly`, `retrieval_contracts`, `privacy_policy`
        Contract dependencies: `cross_session_agent_query`, `context_effectiveness_metrics`
        Worktree required: true
        Gate `cross_session_retrieval_validated`: requires `agent_accessible_cross_session_retrieval` maturity validated; reason: Automatic context assembly should be an experiment after explicit cross-session retrieval proves useful.
        Rationale: Measure whether bounded explainable cross-session context improves outcomes before making automatic context assembly a product behavior.
        - **Retrieve related work from the current caller** (`cross_session_current_caller_retrieval`) - slice; status: implemented; owner: Bmux; repositories: Bmux, Provenance Engine; concept: retrieval; layer: consumer presentation; execution: complete / Shared; parallelism: serial; delivery: merged; acceptance: under observation; maturity: gated
          Depends on: `agent_accessible_cross_session_retrieval`
          Execution notes: Resolve verified caller identity and return bounded evidence with actionable unavailable states while preserving the explicit-ID contract. Isolated tagged build 948 verified a fresh ordinary caller and resume in another pane. Live sequential reuse with multiple retained records and the observed shared Codex daemon fail closed; successful reuse with retained records, other daemon shapes, historical misattribution, and human dogfood remain open. Current-status records fixture evidence and CI limitations.
          Gate `explicit_retrieval_validated`: requires `agent_accessible_cross_session_retrieval` maturity validated; reason: Caller retrieval builds on the validated explicit PE read.
          Evidence: BrianBusby/bmux@73994ec15de8, BrianBusby/bmux#227 by [BrianBusby](https://github.com/BrianBusby)
          Rationale: Make existing PE relationships usable before a caller edits files.
          Acceptance criteria: Retrieve active and historical related work from a fresh caller without a PE ID, with bounded text and machine-readable evidence.; Verify caller isolation, resume, pane reuse, unavailable and ambiguous linkage, freshness, omissions, and the existing no-socket explicit-ID path.
        - **Retrieve work relevant to an explicit task** (`cross_session_task_relevance_retrieval`) - slice; status: planned; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: retrieval; layer: retrieval engine; execution: planned / Shared; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `cross_session_current_caller_retrieval`
          Execution notes: Preliminary PE and CLI implementation supports repository-scoped exact paths, current workspace ticket IDs and literal objective matches, with partial evidence availability and bounded match references. The fixed PE corpus and focused CLI tests pass, including blocker source chronology and limit-omission counts. Isolated tagged build 952 verified all three selectors from a fresh caller, with the two path results inside the output budget. Build 953 reran all three selectors after repository-scope and match-timestamp corrections; the objective also matched an earlier live caller whose prompt contained the objective text. Caller reuse limitations, broader supersession and human acceptance remain open.
          Gate `caller_retrieval_validated`: requires `cross_session_current_caller_retrieval` maturity validated; reason: Task queries depend on verified caller scope and usable evidence navigation.
          Rationale: Rank task evidence above broad repository relationships without requiring prior caller edits.
          Acceptance criteria: Find arbitrary path history, exact ticket evidence and labeled objective matches for a fresh caller while retaining worktree boundaries and references.; Measure corpus recall, irrelevant inclusions, reference coverage, determinism and output size against documented thresholds.
        - **Evaluate retrieval in ordinary agent work** (`cross_session_ordinary_agent_evaluation`) - slice; status: planned; owner: Bmux; repositories: Bmux, Provenance Engine; concept: retrieval; layer: consumer presentation; execution: planned / Shared; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `cross_session_task_relevance_retrieval`
          Execution notes: The user explicitly authorized the complete three-slice package and continuing independent work despite unverified acceptance gates; those gates remain unvalidated. Codex startup guidance and focused tests cover task selectors and outcome revision drill-down. A live patch nested in an exec call is captured as low-confidence inference; PE recognizes the shared Git common directory across worktrees. An isolated tagged reader found a live writer, followed its outcome, inspected its patch, and chose to coordinate. A separate decision case is inconclusive because the reader obtained its rationale from Git history. A failed-attempt reader got empty path and objective results, repeated the failure, and only then found the earlier session via a broad query. Encoded proxy commands and intentionally omitted output summaries limit captured conditions. Tagged build 958 compiled pushed runtime head 54efdaf2e; a fresh agent queried a path and followed a partial outcome. Startup guidance now suggests an unfiltered query after an empty filtered result; tagged build 1034 includes this unevaluated mitigation. Brian chose to retain only referenced script paths and exit status from encoded wrappers, without persisting decoded command text or output; capture is not implemented. See the ordinary-agent evaluation for evidence and remaining work.
          Gate `task_relevance_validated`: requires `cross_session_task_relevance_retrieval` maturity validated; reason: Live scenarios require evaluated task relevance and actionable references.
          Rationale: Test whether retrieved evidence supports a materially better development decision before automatic assembly.
          Acceptance criteria: Record query, evidence IDs and revisions, returned context, and a materially supported next action for each live scenario.; Distinguish live evidence from seeded fixtures and report reproducible comparison and limitations.
    - **Cross-Session Awareness Knowledge Bridge** (`cross_session_awareness_knowledge_bridge`) - phase; status: deferred; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: durable knowledge; layer: knowledge compiler; execution: deferred / Provenance Engine; parallelism: serial; maturity: gated
      Depends on: `agent_accessible_cross_session_retrieval`, `knowledge_compiler_outcomes`
      Gate `cross_session_retrieval_validated`: requires `agent_accessible_cross_session_retrieval` maturity validated; reason: The bridge should consume validated working-memory retrieval behavior, not transient session statements.
      Gate `compiler_implementation_available`: requires `knowledge_compiler_outcomes` maturity active; reason: Cross-session outcomes cannot be promoted into durable knowledge until the Knowledge Compiler exists.
      Rationale: Keeps short-lived cross-session working memory separate from durable compiled engineering knowledge until compiler behavior exists.
      - **Cross-Session Knowledge Compiler Bridge** (`cross_session_knowledge_bridge_milestone`) - milestone; status: deferred; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: durable knowledge; layer: knowledge compiler; execution: deferred / Provenance Engine; parallelism: serial; maturity: gated
        Depends on: `agent_accessible_cross_session_retrieval`, `knowledge_compiler_outcomes`
        Gate `cross_session_retrieval_validated`: requires `agent_accessible_cross_session_retrieval` maturity validated; reason: Bridge inputs should come from validated cross-session retrieval and outcome semantics.
        Gate `compiler_implementation_available`: requires `knowledge_compiler_outcomes` maturity active; reason: The Knowledge Compiler must exist before cross-session outcomes can feed durable knowledge.
        Rationale: Milestone for later promotion of stable cross-session outcomes into durable compiler inputs.
        - **Knowledge Compiler cross-session bridge** (`knowledge_compiler_cross_session_bridge`) - slice; status: deferred; owner: Provenance Engine; repositories: Provenance Engine, Bmux; concept: durable knowledge; layer: knowledge compiler; execution: deferred / Provenance Engine; parallelism: serial; delivery: proposed; acceptance: proposed; maturity: gated
          Depends on: `agent_accessible_cross_session_retrieval`, `knowledge_compiler_outcomes`
          Expected contract domains: `knowledge_compiler_inputs`, `durable_session_outcomes`, `evidence_aware_retrieval`
          Expected code areas: `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineContracts`, `Packages/macOS/ProvenanceEngine/Sources/ProvenanceEngineSQLite`, `docs/planning/cross-session-work-awareness.md`
          Likely conflict domains: `knowledge_compiler`, `retrieval_contracts`, `cross_session_semantics`
          Contract dependencies: `cross_session_agent_query`, `knowledge_compiler_outputs`
          Worktree required: true
          Gate `cross_session_retrieval_validated`: requires `agent_accessible_cross_session_retrieval` maturity validated; reason: The bridge should consume validated working-memory retrieval behavior, not transient session statements.
          Gate `compiler_implementation_available`: requires `knowledge_compiler_outcomes` maturity active; reason: Cross-session outcomes cannot be promoted into durable knowledge until the Knowledge Compiler exists.
          Rationale: Keep nearby active/recent cross-session working memory separate from long-lived compiled engineering knowledge, then bridge stable evidence-backed outcomes only after the Knowledge Compiler exists.

## Parallel Worktree Preflight

Active assignments are derived from roadmap slice nodes with `status: active` or `execution.assignment: current`.

| Slice | Parallelism | Worktree | Branch | Agent/session | Conflict domains | Contract dependencies | Safety |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Diagnose capture and establish baseline (`session_visibility_baseline`) | serial | None | None | None | None | None | single active assignment |

### Dependency-Ready Preflight

| Slice | Selection | Dependency status | Parallelism | Worktree required | Conflict domains | Contract dependencies | Expected contract domains | Expected code areas |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Establish coherent session revisions and conditional interpretation (`session_visibility_revision_integrity`) | planned | blocked by Diagnose capture and establish baseline (`session_visibility_baseline`) is not dependency-satisfying | serial | false | None | None | None | None |
| Deliver useful session summary (`session_visibility_summary`) | planned | blocked by Diagnose capture and establish baseline (`session_visibility_baseline`) is not dependency-satisfying; Establish coherent session revisions and conditional interpretation (`session_visibility_revision_integrity`) is not dependency-satisfying | serial | false | None | None | None | None |
| Explain meaningful progress (`session_visibility_progress`) | planned | blocked by Deliver useful session summary (`session_visibility_summary`) is not dependency-satisfying | serial | false | None | None | None | None |
| Integrate plans and reporting (`session_visibility_plans`) | planned | blocked by Explain meaningful progress (`session_visibility_progress`) is not dependency-satisfying | serial | false | None | None | None | None |
| Make multiple sessions easy to scan (`session_visibility_scanning`) | planned | blocked by Integrate plans and reporting (`session_visibility_plans`) is not dependency-satisfying | serial | false | None | None | None | None |
| Prove reliability and expose coordination contract (`session_visibility_reliability`) | planned | blocked by Make multiple sessions easy to scan (`session_visibility_scanning`) is not dependency-satisfying | serial | false | None | None | None | None |
| React Smart SessionWorkModel consumer (`react_smart_session_work_model_consumer`) | planned | ready | serial | true | `session_work_model_projection`, `react_session_presentation`, `semantic_message_contract` | `session_work_model_contract`, `milestone_semantics`, `semantic_message_contract` | `session_work_model_contract`, `milestone_semantics`, `blocker_approach_change_semantics`, `semantic_explanation_provenance` | `React Smart Session surface`, `bmux SessionWorkModel client`, `Sources/WorkProvenance`, `Sources/ProvenanceEngineContracts` |
| Milestone-to-code relationships (`milestone_to_code_relationships`) | planned | ready | serial | true | `milestone_relationships`, `file_change_attribution` | `milestone_semantics`, `richer_coding_agent_evidence` | `milestone_code_relationships`, `file_change_attribution` | `Sources/ProvenanceEngineCore`, `Sources/ProvenanceEngineContracts`, `Tests/ProvenanceEngineTests` |

## Dependency-Ready Work

- React Smart SessionWorkModel consumer (`react_smart_session_work_model_consumer`) - selection: planned; depends on: `react_smart_session_initial_work_model_consumer`, `react_smart_session_foundation`, `session_work_model_contract_foundation`, `milestone_inference`, `blocker_approach_change_semantics`
- Milestone-to-code relationships (`milestone_to_code_relationships`) - selection: planned; depends on: `milestone_inference`, `richer_coding_agent_evidence_foundation`

## Selected Next Work

None.

## Dependency-Ready But Not Selected

- React Smart SessionWorkModel consumer (`react_smart_session_work_model_consumer`) - depends on: `react_smart_session_initial_work_model_consumer`, `react_smart_session_foundation`, `session_work_model_contract_foundation`, `milestone_inference`, `blocker_approach_change_semantics`
- Milestone-to-code relationships (`milestone_to_code_relationships`) - depends on: `milestone_inference`, `richer_coding_agent_evidence_foundation`

## Deferred Or Blocked Work

- Residual App-Host Background Service Audit (`app_runtime_residual_app_host_service_audit`) - status: deferred; depends on: `app_runtime_browser_devtools_lifecycle_migration`, `app_runtime_sidebar_git_pr_lifecycle_migration`, `app_runtime_notification_push_lifecycle_migration`, `app_runtime_menu_bar_presentation_lifecycle_migration`
- Workspace Display File-Watcher Churn Policy (`workspace_display_file_watcher_churn_policy`) - status: deferred; depends on: `deterministic_app_runtime_composition`
- Local PE SQLite Multi-Writer Policy (`pe_shared_sqlite_writer_policy`) - status: deferred; depends on: `deterministic_app_runtime_composition`
- Historical Codex Transcript Import Startup Boundary Guard (`codex_historical_import_startup_boundary_guard`) - status: deferred; depends on: `deterministic_app_runtime_composition`
- Config Workspace-Launch Canonicalization (`config_workspace_launch_canonicalization`) - status: deferred; depends on: None
- Swift Package Test Determinism Burn-Down (`test_determinism_swift_package_burndown`) - status: deferred; depends on: None
- Python Socket and Tmux Compatibility Test Determinism Burn-Down (`test_determinism_python_socket_tmux_burndown`) - status: deferred; depends on: None
- UI Test Determinism Burn-Down (`test_determinism_ui_burndown`) - status: deferred; depends on: None
- Legacy Bmux-Local Provenance Caller Inventory and Retirement Plan (`legacy_bmux_provenance_caller_inventory`) - status: deferred; depends on: `deterministic_app_runtime_composition`
- Legacy Bmux-Local Provenance Storage Cleanup (`legacy_bmux_provenance_storage_cleanup`) - status: deferred; depends on: `legacy_bmux_provenance_caller_inventory`
- Monorepo Migration Ledger Disposition Closure (`monorepo_migration_ledger_disposition_closure`) - status: deferred; depends on: `monorepo_repository_consolidation`
- Cross-Session Awareness Knowledge Bridge (`cross_session_awareness_knowledge_bridge`) - status: deferred; depends on: `agent_accessible_cross_session_retrieval`, `knowledge_compiler_outcomes`
- Cross-Session Knowledge Compiler Bridge (`cross_session_knowledge_bridge_milestone`) - status: deferred; depends on: `agent_accessible_cross_session_retrieval`, `knowledge_compiler_outcomes`
- Knowledge Compiler cross-session bridge (`knowledge_compiler_cross_session_bridge`) - status: deferred; depends on: `agent_accessible_cross_session_retrieval`, `knowledge_compiler_outcomes`
- Durable Knowledge (`durable_knowledge`) - status: deferred; depends on: `milestone_to_code_relationships`, `milestone_to_architecture_relationships`
- Knowledge Compiler and Validation (`knowledge_compiler_later`) - status: deferred; depends on: None
- Local Knowledge Compiler (`knowledge_compiler_outcomes`) - status: deferred; depends on: `milestone_to_code_relationships`, `milestone_to_architecture_relationships`
- Validate compiled knowledge usefulness (`compiled_knowledge_validation`) - status: deferred; depends on: `knowledge_compiler_outcomes`
- Evidence-Aware Retrieval (`evidence_aware_retrieval`) - status: deferred; depends on: None
- Evidence-aware knowledge retrieval (`evidence_aware_knowledge_retrieval`) - status: deferred; depends on: `compiled_knowledge_validation`
- Validate context effectiveness (`validate_context_effectiveness`) - status: deferred; depends on: `evidence_aware_knowledge_retrieval`
- PE-Backed Agents and Shared Knowledge (`pe_agent_shared_knowledge`) - status: deferred; depends on: None
- PE-backed specialist agent (`pe_backed_specialist_agent`) - status: deferred; depends on: `validate_context_effectiveness`
- Shared knowledge (`shared_knowledge`) - status: deferred; depends on: `pe_backed_specialist_agent`
- Shared retrieval (`shared_retrieval`) - status: deferred; depends on: `shared_knowledge`
- Curated training corpus (`curated_training_corpus`) - status: deferred; depends on: `pe_backed_specialist_agent`
- PE-trained behavior layer (`pe_trained_behavior_layer`) - status: deferred; depends on: `curated_training_corpus`
- Organization-specific engineering intelligence (`organization_specific_engineering_intelligence`) - status: deferred; depends on: `shared_retrieval`, `pe_trained_behavior_layer`
