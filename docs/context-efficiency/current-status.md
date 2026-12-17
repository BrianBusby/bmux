# Bmux Context Efficiency: Current Status

This file is the live handoff index for context-efficiency, provenance, and
handoff work. Volatile project-state facts are generated from manifests and must
not be maintained here.

The workspace PR activity follow-up is under implementation on `workspace-pr-activity`.
It retains PR URLs, display metadata, and observed activity timestamps in workspace
restore snapshots and replays linked session evidence where available; historical
capture is partial. Transcript-only prompts update activity using their source time.
The affected prompt and activity suites passed 37 tests; the metadata and
transcript follow-up passed 22 focused tests. History-read performance
and dogfood remain open. Command-only activity is recovered from retained session
evidence on reload; live command-only recency updates are not yet covered.

The session and turn visibility initiative is registered in Project Truth. Its
[baseline record](../planning/session-visibility.md) tracks the initial source map,
controlled probe, six dependent gates, and unverified native behavior. The
baseline is active in an isolated worktree. PR #227 is merged but its
caller-retrieval acceptance and dogfood caveats remain under observation.

The ownership-isolation work in draft #257 retains independent turns and marks
contested turn evidence unresolved. Its schema-index prerequisite is #291.
Safe partial session outcomes retain their turn references using existing
citation-aware revision retention. The prototype needs final review, a tagged
dogfood build, and hosted checks;
older clients cannot open a database migrated to schema 32. Historical
cross-session revisions captured before a conflict are unavailable when their
ownership can no longer be established. Plan validity and stale activity remain
separate open issues. The #267 candidate preserves legacy plan steps with
unverified agent-reported labels. Response envelopes qualify historical claims
without changing stored revisions; other semantic consumers remain unverified,
and provider acceptance is not established.

The Codex updater/launch follow-up is recorded in
[implementation notes](../implementation-notes/codex-update-workspace-exit.md) and
[the shared-session control decision](../product/shared-session-control-decision.md#codex-01610-compatibility-and-launch-resolution-october-8-2026).
It does not advance broader Session lifecycle or provider-parity milestones.

The PE outcome storage retention slice introduces schema 29, compact session
outcome storage, citation-aware payload retention, and bounded diagnostics.
Live maintenance completed on 2026-10-28: legacy citations were indexed,
107,535 redundant historical payloads (244.2 GB logical JSON) were retired,
and the 631.6 GiB file was rebuilt as a 20.3 GB SQLite database. The event
ledger, current outcome payloads, and retained citations passed parity and
integrity checks. A verified compressed original remains available for
recovery. The older pr221 smoke-test app was closed after it successfully
reopened and wrote to the replacement. Sustained ingestion still requires a
tagged build with the bounded writer and runtime growth dogfood; older builds
must remain closed. See the
[PE storage retention policy](../../Packages/macOS/ProvenanceEngine/docs/storage-retention.md).

The ordinary Codex monitor cursor follow-up reads at most 64 KiB per cycle,
keeps at most 4 MiB of an unfinished JSONL line, skips malformed lines with a
count, and stores only versioned file identity and acknowledged complete-line
offsets in private bmux state. Restart reconstructs parser context from the
acknowledged prefix without reappending to PE. Cursor and status files expire
after 30 days; status reports unread bytes, skipped lines, retry state, and a
five-minute lag threshold without transcript payloads. This hardening is under
observation pending tagged dogfood. It does not authorize sustained ingestion until the bounded-writer build
and tagged runtime growth dogfood pass.
See [the cursor implementation record](../planning/live-codex-cursor-hardening.md).
The shared Codex transcript adapter also omits completed assistant-message
bodies from both live tailing and historical import. It continues to append
provider identity, prompts, plans, completed commands, visible commentary or
explicit provider summaries, and file-change attribution through PE. Generic
reasoning text and raw content are excluded. Previously accepted
assistant-message events remain in the event ledger and can be replayed; this
policy change does not erase them.

The workspace ticket-delay follow-up is recorded in
[implementation notes](../implementation-notes/workspace-ticket-delay.md).
It reduces outcome projection write contention and restores failed observation
retry eligibility; the broader shared SQLite writer policy remains open.

The managed provider-runtime follow-up is recorded in
[implementation notes](../implementation-notes/managed-codex-runtime.md). It isolates
connected Codex launches from global CLI updates without widening control capabilities.

The Project and Workspace Explorer archive foundation merged in #175 and #177;
the bmux history adapter merged in #178.
PE now has a public, bounded close-snapshot archive contract keyed by the
restart-stable workspace ID; archived metadata is retained
until explicitly cleared, and restoration must leave the archive intact. The
user-close path now records a last-known snapshot through that public contract.
Its activity timestamp covers linked session lifecycle, prompt, and turn
evidence. PE exposes the bounded workspace-keyed session query with partial
coverage explicitly marked. The adapter joins archive
records to live workspace presence by stable ID, keeps open cards visible if
history loading fails, and adds a targeted local-workspace reopen action that
strips saved agent startup commands. Close capture can replay a persisted close snapshot after an interrupted PE
write; termination before that restore snapshot reaches disk remains uncovered. The
`workspace-explorer-projection` slice adds pure scope, grouping, filter,
unique-count, and held-status rules. Merged PR #180 adds a separate native
Project and Workspace Explorer window with read-only retained session detail,
explicit reopen, per-view arrangements, and a Debug history fixture. Its native
view is under observation. The main workbench now presents Explorer in place of
the workspace surface and moves the workspace rail away. Workspace View restores
the surface and shows the live workspaces matching Explorer's current scope and
filters in the rail. Workspace View shows removable chips for Explorer's
active scope, collection, and grouping filters, including group-card Focus
choices. Removing a chip updates the same Explorer filter and live rail.
Explorer navigation and filters survive the switch; the UI transition remains
under dogfood observation. The 15 focused Explorer tests,
tagged build, Swift file-length and warning budgets, test wiring, and
project-doc validation/generation/freshness checks pass. The broader read-only
project-doc CI gate hit GitHub's evidence API rate limit; keyboard, reduced-motion,
and live transition dogfood remain open. The `workspace-explorer-staged-loading` slice is
under observation: it publishes live cards immediately, then resolves retained
history and closed counts without resetting view state.
Merged PR #182 adds a tab-list invalidation path for an already open Explorer window. New live workspaces appear
as uncounted provisional cards while PE facts load. PE schema version 27 repairs
existing version-26 stores that lack the archive table; this was observed in
the tagged build's retained-history error state. Recovery now runs in an
actor and reuses the archive read on ordinary refreshes, rereading only after
a replay attempt. These changes remain under dogfood observation. Merged PR #183
stabilizes group identities during reordering, improves card keyboard focus and
grouping controls, and orders scope as Open, Closed, All with Open as the default.
Merged PR #184 holds the previous result and counts while excluded cards fade
for 170 ms, then commits the latest filter or scope result. Merged PR #185 captures verified status before a workspace closes, stores it in PE's optional archive snapshot field, and shows it only as historical context. Merged PR #186 adds an Explorer-origin return route to the existing live workspace titlebar while keeping the separate Explorer window and its saved collection arrangement. Merged PR #187 completes the All projects → collection → workspace chain and adds a retained-history action backed by PE’s exact linked-session count. Older records have no recorded status; a later close without one does not reuse the earlier value. Merged PR #188 adds completed command and assistant-output timestamps to PE workspace-session activity ordering; session metadata refreshes remain excluded. Merged PR #189 gives group disclosure and Focus controls distinct keyboard focus and VoiceOver meaning. Merged PR #190 adds plan updates and file-change attributions to meaningful activity. The active `workspace-explorer-history-pages` slice moves retained-session page requests into a child model so late or overlapping responses cannot replace newer history and PE’s unique session total remains available. Complete project metadata, close-snapshot force-quit durability, and reduced-motion dogfood remain open. See
[the implementation record](../planning/workspace-explorer-implementation.md).

The `explorer-pe-session-history` follow-up adds a paged PE workspace-history
read over retained session evidence and joins it to the Explorer's live and
archived workspace rows. This surfaces sessions from other bmux runs even when
no close archive was written. Such rows are read-only historical presence;
their live or closed state cannot be verified by the current process. The
Explorer's Past scope includes both archived closures and session-only history.
The existing archive-history clear marker also hides session-derived workspace
identities whose last observed activity predates the clear, without erasing
session evidence. The next slice bounds both workspace-history and per-workspace
session requests to 25 records per cursor page. Explorer keeps loaded pages,
offers a continuation action, and follows further pages when a filter needs
more matching historical rows. A compact PE facet read supplies filter choices
before their cards are loaded. Archived rows with newer PE session activity are
treated as unverified history and do not offer Reopen. This remains under
observation pending tagged-build dogfood of counts, filter options, and detail
pagination.

## Work Brief local slice

Merged PR #213 adds a built-in, read-only Work Brief window over
current bmux workspace presence and accepted PE workspace display facts. It
shows local work, verified input/error attention, source health, explicit ticket
and PR links, and evidence behind displayed relationships. Navigation validates
stable workspace, runtime, and surface IDs before using the existing workspace
selection and focus-flash actions. The `work-brief-external` slice adds
bounded, read-only Linear assigned issues and explicitly scoped GitHub pull
requests. It shows source health, observed review waits, exact ticket/PR
relationships marked as inferred joins between observed links, and external
work without a local workspace. A partial or failed
refresh keeps prior facts with their original check time. The stacked
`work-brief-conversation` slice answers supported questions over this same
snapshot and shows the source-backed items and links; unsupported questions
are stated explicitly. The stacked `work-brief-changes` slice compares current
facts with bounded metadata from the last viewed brief and shows only verified
new or changed items. It compares metadata captured within 30 days, deleting
expired preferences when Work Brief next opens, and never treats a failed
source refresh as a disappearance. A capped baseline explicitly marks
comparisons with incomplete prior coverage. No question history or external
content bodies are persisted. The
cross-service Work Brief projection is bmux-owned; PE remains the owner of
durable engineering evidence. The merged local slice remains under observation;
the external and conversation slices await tagged dogfood and merge. See [the local record](../planning/work-brief-implementation.md)
and [the external record](../planning/work-brief-external.md).

## Cross-session context work package

The cross-session context assembly experiment now tracks three sequential
slices: current-caller retrieval, task relevance, and ordinary-agent evaluation.
The first remains the formally selected slice in Project Truth; it was merged
with documented caller limitations. Slice 2 implementation and evaluation are
in progress on a separate branch. Slice 3 is not implemented.
The existing explicit-ID retrieval and Smart Session awareness remain implemented.
The Knowledge Compiler bridge is outside this work package.

Current-main inspection: `CLI/BMUXCLI+ProvenanceSessionsRetrieval.swift` uses
`relatedSessions(...)` with an explicit PE ID, and the existing collision read
starts with the target's changed artifacts. PE's related-session documentation
already describes same-repository relationship evidence and bounded briefs.
`CLI/BMUXCLI+SessionsList.swift` tracks active provider sessions per surface;
`WorkProvenanceSessionLifecycleRecorder` records provider identities, but its
sidecar lifecycle path has no workspace or surface ID. Do not assume these
facts alone prove a unique caller-to-PE link. The current CLI verifies the live
caller surface, provider hook record, provider thread and PE association; ordinary
terminal capture still needs live validation, including restart and pane reuse.

Slice 1 has a PE caller-association prerequisite in progress: the public read
can constrain workspace, surface, and provider identity together and reports
ambiguous matches. Seven focused SQLite association tests pass. A separate PE
fixture confirms a fresh session with no changed artifacts finds active and
closed same-repository peers with evidence-backed reasons. A focused regression
also covers an older delayed association after a resume; the projection retains
the newer surface and provider identity. Schema 31 adds independent observation
times for the two identity fields, so a later observation that omits either
field does not mask an earlier identity update. Upgraded rows initialize those
times conservatively from the existing last observation, because the old
projection did not retain per-field times; replay from the ledger reconstructs
the precise times. The migration and use alongside an older running build still
need isolated runtime verification. The current CLI path and 12 KiB compact
JSON response are implemented locally. The focused CLI fixture passes for two
caller surfaces, active and closed peers, stale failed validation, explicit-ID
and outcome drill-down, missing app linkage, and output-budget omissions. Build
942 succeeded on commit `30f9de034`. An ordinary Codex invocation against
isolated PE data captured the session association, but sandboxed socket access
returned `app_linkage_unavailable`; with approved socket access the query found
that Codex does not populate the active-surface hook map. A separate red regression and resolver correction now pass all three focused
CLI tests. A repeat invocation from that Codex session, with approved socket
access and the corrected CLI, returned both seeded peers (active and completed)
using `same_repository`: 9,840 bytes, no budget omissions, completed outcome
revision `session-outcome-revision-bec735faa019da61440c2705`. The running app was build 942. Isolated tagged build 943 (`cross-session-current-fix`)
succeeded on the pushed implementation; its CLI repeated the same 9,840-byte
result from the original live pane with approved socket access. The completed
revision was also inspected with no app socket. Sandbox access without
escalation remains an open limitation; a fresh session in build 943, actual
resume/pane-reuse scenarios, and user dogfood remained unverified at that point. The hook store
retains earlier Codex sessions and does not identify the current surface owner.
When multiple records name the same workspace and surface, caller retrieval now
fails closed with `ambiguous_caller` and recommends a fresh pane; successful
reuse of that pane remains an unmet acceptance criterion. The store prunes
records after seven days without an update when a subsequent store operation
runs, but that delay is not an ownership guarantee.
The ordinary shared Codex app-server was observed running hooks for two panes
with the first pane's inherited workspace, surface, and PID. A diagnostic
`codex --no-daemon` invocation linked its own pane, but does not establish
support for default launches. A process-ancestry guard now rejects the observed
`codex app-server --managed-daemon` shape while walking to the hook-record PID,
and returns unavailable if that PID is missing, unreachable, or cannot be
inspected; unrecognized daemon shapes remain unverified. Default
shared-daemon retrieval remains unsupported. Socket-unavailable responses now
describe app, path, and sandbox recovery in both text and machine-readable form;
later tagged runtime evidence is recorded below.
In an isolated build 944 fixture using the normal PATH shim and managed Codex
0.162.0, sessions `01a1d1ab-82ce-7132-ac45-b69d9b6bd2a3` and
`01a1d1ac-2b5d-7de1-a9eb-8848bfca21e2` each resolved itself and returned the
other, with approved socket access. Their compact responses measured 11,755 and
11,746 bytes, respectively, with two budget omissions each. The subsequent
owner-boundary test CLI returned the first target with its peer (12,097 bytes)
and rejected the direct shared-daemon caller as `caller_ownership_unavailable`.
Build 944 predates the socket and ownership corrections. Earlier shared-daemon hook ingestion persisted misattributed workspace, surface,
and boundary evidence; the read guard does not repair that existing history.
Newly generated hooks mark untrusted or uninspectable parentage before detaching;
the worker omits pane-bound PE association and transcript-monitor startup without
an affirmative marker while retaining ordinary lifecycle handling. Older installed
hooks lack the marker and likewise fail closed for these PE writes until refreshed
with `bmux hooks setup codex`; normal wrapper launches regenerate their scripts.
The probe checks the observed immediate-parent shape, so other daemon arrangements
and PID reuse in the OS process snapshot remain unverified.
With the refreshed test CLI and isolated build 944 app, normal-shim session
`01a1d22d-d42b-7f53-a84f-71d0805a1c9b` retained its PE session and workspace
association and retrieved the two seeded peers (9,840 bytes). After turn
completion, direct shared-daemon sessions `01a1d22e-bf17-7ff0-9312-b021e3de186f`
and `01a1d22f-5160-7b21-bfe6-8a26d721faf9` retained lifecycle records but had
no PE session or workspace-association rows. This check used isolated data;
that check used a test-built CLI.
Two further isolated normal-shim sessions with a custom Codex 0.162.1 binary
also resolved their own target and returned the other (8,588 bytes and three
budget omissions each). Their tty-attached hook processes recorded matching
workspace and surface associations. Separate unwrapped persistent-hook sessions
used the shared daemon and did not establish that binding.

Tagged build 948 (`cross-session-attested`) succeeded on implementation commit
`14c437c8c`, using an isolated home, hook store and PE database. An ordinary
managed Codex session `01a1d235-ffbd-74b2-8305-3c94b1cd2add` retrieved the
seeded active and completed sessions before edits with approved socket access:
9,840 bytes and zero budget omissions. After exiting and resuming that session
in another pane, the same query returned the same target and peers, also 9,840
bytes; the related-session revision was
`related-session-revision-0026a76e491506f04fcd1848`. This verifies the observed
resume path. A new session in the vacated pane resolved itself and returned the
resumed session, with one budget omission (8,376 bytes). After that session
exited, another fresh session in the same pane returned `ambiguous_caller` and
`start_fresh_pane`: retained records prevent successful reuse when multiple
records claim the pane. The default sandbox denied socket access without approval. Build 948 updates PE
to schema 31; use isolated data while an older app is running. The older app
rejects newer schema, so do not point it at the upgraded database. CI Project
Truth passed; workflow guards are blocked by expired unrelated feature flags,
which also prevent downstream checks. The user approved merging PR #227;
broader independent dogfood remains open.

After PR #227 merged, slice 2 preparation began on `cross-session-task-relevance`.
The [evaluation specification](cross-session-task-relevance-evaluation.md) fixes
expected fixture IDs and thresholds before ranking work. The caller slice remains
below validated maturity because sequential reuse with retained records still
fails closed. Ticket facts come from current workspace display metadata linked
to sessions; their historical validity remains unknown.

Slice 2 preliminary implementation adds PE-owned exact path, exact current
workspace ticket and literal objective selectors, combined as an intersection
within the target's observed repository. Direct matches retain reasons and
source references; task evidence availability is partial when coverage is
unknown. The CLI accepts the selectors and includes match evidence. Two focused
PE fixture tests pass, including stable limit omissions and a recorded blocker
resolution; the broader related session suites passed 22 tests. The fixed PE
corpus returned all six required IDs with evidence, excluded unrelated sessions,
and verified stable limit omissions. The focused macOS CLI suite passed five
tests, including all selectors and compact blocker chronology after an observed
red/green regression. The fixed corpus and tagged live selector queries are recorded in the
evaluation specification. Human acceptance and ordinary-agent decision
scenarios remain open. Build 951 exposed a 12 KiB
compaction issue: its path query dropped one of two matches. A red/green CLI
regression now trims secondary detail before whole results. In isolated build
952, a fresh ordinary Codex caller retrieved both path peers in 10,052 bytes,
and the ticket and objective peers in 6,228 and 6,186 bytes, all with zero
result omissions and match references. The socket required approval; the
fixture evidence was seeded, and the repository remained clean. Slice 1's reuse and
shared-daemon limitations still apply; the task relevance gate is not validated.
A follow-up review found cross-repository path, ticket, and objective matches
and misleading match observation times when a session spans repositories. PE
now scopes each match to its recorded source repository and uses its matching
event timestamps. Red/green regression tests cover these cases; facts without
repository attribution remain unavailable. Isolated build 953 reran the three selectors from fresh caller
`01a1d37a-f2ca-7cf0-ab9f-6b03872bf16b` with explicit socket approval:
path returned both seeded peers in 10,052 bytes, ticket returned the seeded
historical peer in 6,228 bytes, and objective returned that peer plus the prior
live caller (whose prompt contained the literal objective) in 10,886 bytes.
All reported zero result omissions. The seed evidence remains distinct from
the live caller evidence; this is not an agent decision experiment.

Slice 3 preliminary work adds bounded Codex startup guidance for querying task
selectors and following session-outcome revisions. The Codex hook test suite
passed nine tests; standalone Codex 0.162.1 startup and resume probes each
received a fresh hook context marker. In isolated tagged build 954, an ordinary
Codex agent independently invoked the suggested path query and retried with
socket access. An initial fixture run had inherited the invoking terminal's
bmux environment; it was stopped and repeated with routing variables cleared.
The clean managed-runtime writer edited `Sources/CachePolicy.swift`, but its
patch appeared inside a Codex `exec` call, which the importer did not recognize,
and that writer's transcript monitor did not start because the test app was
launched as a child of the evaluating Codex process and was treated as nested.
A manual public-CLI import of the live transcript added 18 events but zero file
attributions. A focused red/green fix now recognizes an
immediately awaited literal nested patch as low-confidence inference, retaining
that classification in compact evidence; conditional code stays unsupported.
A subsequent isolated build 955 launched through macOS Launch Services started
its monitor and captured live writer `01a1d39c-f6c9-7531-938e-d942c6e0c479`'s
edit as inferred file evidence. The reader's path query nevertheless returned
empty: the two worktrees had distinct repository IDs but a shared recorded Git
common directory. A red/green PE regression now includes that directory in
repository identity; malformed empty or relative values are excluded. A second
regression scopes broad shared-artifact reasons to the repositories of the
artifacts themselves. Both fixes pass focused PE tests; tagged end-to-end
retesting remains pending. The earlier
reader independently queried by path and objective, followed a session outcome
revision, and recommended confirming coordination, but the useful cache
rationale also came from a local file, so this does not prove retrieval improved
the decision. Automatic capture, concurrent-work success and the failed-attempt
scenario remain open. A separate global Codex 0.162.1
fixture run reported IPC decoding errors when reading files; it made no edits.
In a later Launch Services run, a fresh reader found a live writer across linked
worktrees, followed its outcome and inspected its uncommitted patch, then chose
to coordinate before editing. The [ordinary-agent evaluation](cross-session-ordinary-agent-evaluation.md)
records its query and references. This single observation does not establish a
general improvement. A later decision reader followed the outcome but obtained
the rationale from Git history, so that case is inconclusive. A failed-attempt
reader's path and literal-objective queries returned empty, and it repeated the
read-only failure before a broad query found the earlier session. The
[evaluation](cross-session-ordinary-agent-evaluation.md) records both negative
results, revisions and the encoded-command capture limitation. Tagged build 958
compiled pushed runtime head `54efdaf2e`; a fresh ordinary agent on that build
queried the cache path, found three sessions and followed a partial outcome.
The startup guidance now asks for an unfiltered related-session query after
an empty filtered query. Tagged build 1034 includes this mitigation, but its
effect on the failed-attempt scenario has not been evaluated. Brian chose to
retain only the referenced script path and exit status from encoded command
wrappers, without storing decoded command text or output; that capture and
both remaining ordinary-agent acceptance scenarios are still outstanding.

Remaining work: resolve the formal slice gates and remaining caller limitations,
review and deliver slice 2, and capture the slice 3 ordinary-agent decision
scenarios using live evidence. The original checkout has unrelated edits.

## Current Generated Truth

- [Project status](../generated/project-status.md)
- [Ownership boundary](../generated/ownership-boundary.md)
- [Repository status](../generated/repository-status.md)

Update `project/repo-status.yaml` for monorepo-local slice, release, capability,
or caveat changes. Shared milestone, gate, ownership, roadmap, and policy
changes belong in root `project/project-state.yaml`. The old
`project/shared-project-source.yaml` pointer is obsolete.

The selected hybrid Focus workbench slice is under observation on
`hybrid-focus-design`. The normal workspace path now exposes one coherent
Terminal / Chat / Focus / Learnings host: Terminal remains the native provider
surface, Chat retains its existing connected/read-only boundary, Focus uses the
source-backed factual projection with stable completed-turn ordering, and
Learnings is an honest unavailable state. The native shell now uses rich rounded
workspace cards, retained assigned colors, a restrained card-only selection border,
separate link controls, a prominent shared workspace header, and underline view
navigation. Focus puts current evidence before restrained newest-first history,
with identity/thread detail behind disclosure. The selected header receives the
owning native workspace title, assigned color, source-supported activity, and
all known PE-backed ticket, pull-request, project, and owner links. Token
attribution and curated learning records remain unsupported data dependencies.
A tagged build is reproducible with the pinned sources plus the local
Ghostty/Bonsplit cache workaround. Earlier tagged-app CUA capture returned
`cgWindowNotFound`; shell `screencapture` lacked Screen Recording authorization
and ScreenCaptureKit aborted in `CGS_REQUIRE_INIT`. Native inspection worked in
Chat build 698: fresh-workspace Chat startup, Shift+Enter, Enter delivery and a
completed ChatGPT response at the fallback model with inherited xhigh effort
were verified. Terminal accepted click/typing after Chat, and Chat retained the
same conversation on return. Light, narrow, Focus and broader recovery remain
unverified. The supplied build-612 screenshot remains before-state evidence for
the removed shared perimeter.

The `shared_session_chat` implementation is delivered through merged PR #139,
which includes the exact head of PR #126. Acceptance remains under observation
in the root manifests. See [the shared-session control decision](../product/shared-session-control-decision.md)
for the capability matrix and evidence. Chat-first startup uses the existing
shared-host launch path: a plain idle local shell can start a new connected
Codex terminal when Chat opens, and its first prompt can be sent from Chat.
Existing ordinary CLI sessions stay intact and offer an explicit new connected
session instead of an inferred attachment. Renderer visibility owns Terminal
focus eligibility, including retained WebKit host transfers. Startup is guarded
against duplicate requests and late completion after navigation or source-panel
closure. Failed startup offers an explicit retry; provider actions are never
blindly resent. New ChatGPT startup checks the connected client catalog and uses its default
only when the saved model is unavailable; valid hidden models and custom/API
providers retain their configuration. This writes no global configuration.
Configured repository and new-tab Codex launches reserve their own connected host and replace the owned placeholder with the connected PTY. The [build 721 startup follow-up](../implementation-notes/repo-codex-startup.md) covers placeholders that start during host preparation and the installed Codex 0.162.0 version gate; build 723 verified the native repo menu and a completed reply in Terminal and Chat. User dogfood and a transient connection-feedback observation remain open. Startup shows loading in Chat and Terminal; replacement preserves the logical surface, tab, selection and canvas membership. Native build 700 verified the actual bmux and companycam-mobile repository menus, first Chat-only prompts, completed replies, Terminal click/typing, return to the same conversation and latest-prompt footer reconciliation. Literal supported launch options and workspace environment values are preserved; setup scripts, compound/resume commands, custom executable paths and commands sent into an existing terminal keep their ordinary CLI behavior. Connected transcript prompts now replay resource acquisition through the existing
prompt-mention PR resolver only after PE accepts the current prompt and the live
registry session and exact terminal panel still match.
Initial transcript discovery runs the existing bounded prompt seeder, including
when a new Chat session's rollout appears only after its first turn starts.
Tailer registration precedes registry publication; initial discovery and hook
replay share one seeding path without duplicating the first scan.
Resolved PR title/author
feed the existing PE and Linear workspace-link projection; this does not write
stored descriptions or trigger title-generation hooks. Newly launched connected
Codex hosts now use the existing per-invocation wrapper with app-owned socket,
workspace and surface routing, restoring the regular prompt/stop auto-naming and
agent lifecycle hooks. The reference rail observes immutable card updates above
its list boundary; both card layouts cap prompts at three lines and replace the
close control with the existing activity spinner. Shell mode changes now disable terminal and browser portal rendering while Chat
or Session is selected, so later workspace layout reconciliation cannot reveal
a retained terminal over those views. Returning to Terminal re-enables the
existing layout reconciliation path for selected/retiring workspaces; background-only
mounts stay portal-disabled. Build 710 passed native mode-switch checks; the
background-mount refinement still needs a fresh build and dogfood.
Existing host processes retain their original environment until restarted. Fresh-host dogfood remains required. Fresh-read failures,
replaced or ambiguous sessions, older/superseded batches and duplicate replay
cannot initiate lookups. Resource authorization uses the prior accepted PE prompt
and bounded in-flight request state, including overlapping persistence; it never
feeds card/footer display or filters ledger capture.
Authorization reads leave the UI cache unchanged; scheduled refresh owns cache
publication and sidebar notification, including prompts without resource mentions.
PE's retained arrival-order
prompt merge can still regress the footer during historical replay; correcting
that authoritative projection remains separate work.
Branch presentation still requires PE's associated worktree; an uninspectable
recorded checkout does not justify substituting a PR head branch or an unrelated
local worktree. Connected-session worktree confirmation remains under observation.
Chat has no Interact in Terminal or Send buttons. Enter queues a prompt;
Shift+Enter, composition, pending delivery and uncertain delivery retain their
guards. Both bundled React consumers use the same composer. Queue and
expected-turn steering retain their verified native transport boundary. Ordinary attachment, structured interruption, and broader
recovery acceptance remain open. Do not rebuild a currently used tag; use a new
isolated build for this slice. Process Integrity remains the broader frontier,
and this assignment does not authorize unrelated cleanup.

The remaining patched-area audit backlog is now represented in Project Truth.
The selected next Process Integrity slice is
`app_runtime_browser_devtools_lifecycle_migration`; that backlog is not being implemented in the Chat branch. The planning snapshot and grouping rationale live in
[`docs/process-integrity/remaining-patch-audit-backlog.md`](../process-integrity/remaining-patch-audit-backlog.md),
with detailed historical context in the runtime composition and mobile-host
audit documents.

Do not treat this planning state as authorization to implement cleanup inline.
Runtime lifecycle, workspace mutation, deterministic-test, legacy provenance,
monorepo-ledger, and PE runtime-policy work should be selected as future slices
according to the generated Project Truth frontier.

## Read Order

1. `AGENTS.md`
2. `docs/README.md`
3. `docs/generated/project-status.md`
4. `docs/generated/ownership-boundary.md`
5. `docs/generated/repository-status.md`
6. `docs/process-integrity/remaining-patch-audit-backlog.md`
7. `docs/architecture/README.md`
8. `docs/architecture/system-overview.md`
9. `docs/architecture/implementation-map.md`
10. `docs/product/coding-session-views.md`
11. `docs/planning/monorepo-migration-ledger.md`
12. `docs/roadmap.md`
13. `docs/provenance-integration.md`
14. `docs/context-efficiency/roadmap.md`
15. `docs/context-efficiency/milestones.md`
16. `docs/context-efficiency/adr-001-provenance-engine-extraction.md`
17. Relevant bmux skills for Swift/package/build/test/localization work.

## Readable expanded prior turns

The user-selected native presentation slice is tracked in
[implementation notes](../implementation-notes/readable-expanded-prior-turns.md).
It preserves the factual projection, canonical identity and associated results;
its scope is historical turn readability only. The feature now stacks on the
verified build-715 source (`db3c8c1c0`) so the existing sidebar styling and
workspace tab-selection behavior are preserved; the original main-based build
717 was rejected for omitting those changes. Provider telemetry gaps and live
visual/accessibility acceptance remain open. It does not advance Claude rich
parity, lifecycle correctness, semantic milestones or delivery proof.

Build 720 dogfood exposed a white-on-white expanded evidence card when the
system appearance was light but the workspace shell stayed dark. The
[contrast follow-up](../implementation-notes/expanded-turn-contrast.md) has a
rendered regression and a scoped palette fix. Isolated build 721 passed live
contrast inspection on a new Codex 0.161.0 verification session; user acceptance
and broader accessibility coverage remain open. This does not change evidence or provider lifecycle semantics.

## Current Boundary

Do not add new provenance consumer behavior to bmux-local direct SQLite readers,
`WorkProvenanceStore`, or `BmuxLegacyProvenanceClient`. Those remain only for
legacy support, tests, and lifecycle trace presentation until a separate cleanup
slice removes or replaces them.

Execution telemetry remains bmux-owned high-frequency runtime state. Provenance
Engine receives only explicitly approved durable engineering evidence through
the public SDK. The accepted next direction is more precise: raw provider
streams and deltas stay live/ephemeral in bmux, while selected completed or
meaningful evidence units may become durable PE evidence once explicit
contracts, retention policy, and privacy review exist.

Live Terminal Codex Evidence Ingestion and Coding-Agent Evidence Source
Reconciliation remain implemented. Engineering Observation Period dogfood in a
normal live Codex terminal session exposed a correctness gap that is now
represented by `live_codex_evidence_convergence_correctness` and marked
implemented after real dogfood validation. The correction slice owns continuous
transcript tail convergence, factual projection freshness, visible
commentary/summary classification, provider/model/effort metadata, and identity
labeling for ordinary bmux-hosted Codex CLI sessions.

Hook and transcript observations now converge on provider turn identity when
Codex exposes it. The hook feed payload forwards `turn_id`, hook prompt
evidence uses that provider turn instead of a synthetic hook turn, transcript
prompt IDs canonicalize by provider turn when available, and prompt-only
transcript backfill no longer creates duplicate transcript-specific turns.

Three-view session boundary: Terminal is the original provider CLI, Chat is the
styled conversation with connection-scoped capabilities, and Session is the
PE-backed work overview. The old Native/Terminal labels are historical; renderer
identifiers and persisted selections must retain their existing meanings.
Chat never owns the original terminal process and PE is not a control transport.

Normal terminal Codex rich evidence is implemented for active bmux-managed
Codex sessions under the current factual evidence contract. Historical import
remains available via `bmux provenance import codex-transcripts`, and active
sessions use the same canonical evidence semantics through live transcript
ingestion. PE semantic work must consume this reconciled factual foundation
rather than repairing hook/transcript duplication, stale projections, or
metadata mistakes downstream.

Deterministic Turn Outcome Projection is implemented in the Provenance Engine
package inside the bmux monorepo. `turnOutcome(...)` exposes a revisioned,
rebuildable factual outcome for one coding-agent turn with field or item
evidence references, source evidence watermark, repository/worktree boundary,
validation command attempts, explicit continuation state, and completeness
metadata. It remains below semantic `SessionWorkModel` interpretation and does
not summarize, rank, or inject cross-session context.

Session Outcome aggregation is implemented on branch
`session-outcome-aggregation` as the next factual PE layer above Turn Outcome.
`sessionOutcome(...)` exposes a revisioned, rebuildable outcome projection for
one coding-agent session, aggregates exact accepted `TurnOutcome` revisions,
preserves ordered constituent turn references, reconciles latest factual plan
state, records repository/worktree/branch/HEAD boundaries without silently
mixing incompatible boundaries, and exposes completeness/source-availability
metadata. It remains below semantic `SessionWorkModel`, Smart Session UI,
cross-session retrieval, context injection, and Knowledge Compiler output.

Cross-session work awareness foundation is implemented on branch
`cross-session-work-awareness-foundation` as the first PE-owned read-only
related-session layer above Session Outcome and SessionWorkModel.
`relatedSessions(...)` accepts a target PE session id plus bounded result,
omission, recent-time, and revision options. It returns deterministic
related-session briefs with typed relationship reasons, exact Session Outcome
revision ids, compact Session Outcome facts, optional existing SessionWorkModel
semantic fields with their original provenance, freshness/source-watermark
metadata, and explicit completeness states. It remains read-only and does not
add prompt injection, agent coordination, raw transcript sharing, proactive UI,
artifact-collision warnings, Knowledge Compiler behavior, or new milestone,
blocker, decision, risk, approach-change, or architecture inference.

Artifact and change collision awareness is implemented as the next PE-owned
deterministic read above Session Outcome and related-session discovery.
`artifactCollisions(...)` returns bounded possible-collision candidates for a
target session, exact normalized artifact path, participating sessions,
repository/worktree/branch/HEAD boundaries, temporal overlap state, freshness,
completeness, source watermarks, Session Outcome and related-session projection
revisions, and supporting evidence references. It is intentionally possible
collision awareness only: it does not infer semantic incompatibility, rename
identity, overwrite risk, correctness, obsolescence, coordination policy,
prompt/context injection, bmux UI, proactive notification, whole-transcript
sharing, or Knowledge Compiler behavior.

Live prompt-link repair is implemented for active Codex sessions: on
`UserPromptSubmit`, bmux now starts/resumes transcript observation and runs the
bounded Codex prompt backfill even when no mobile chat subscriber is attached,
so PE can receive prompt evidence and a `lastSubmittedPromptSessionID` for the
Session tab. Dogfood on build 480 showed prompt evidence was recorded but not
linked when transcript backfill resolved only the runtime workspace id; the
runtime now resolves prompt evidence through all routed app tab managers so the
stable workspace display row receives the session link. This does not complete
the broader semantic-session product. Routed workspace display refreshes now
notify the owning tab manager rather than only the startup manager, so linked
prompt state can update immediately in the window that owns the workspace.

Workspace coding-agent session linkage hardening is the current reliability
slice. The recurring empty Session state came from treating Workspace Display
metadata, especially `lastSubmittedPromptSessionID`, as the authoritative bridge
from a workspace to a PE coding-agent session. The intended corrected boundary
is factual and PE-owned:

```text
Codex evidence
-> identity reconciliation
-> durable PE workspace/session association
-> factual projection
-> Session/Smart Session consumers
```

bmux may continue to write bounded prompt/display facts for workspace rows, but
native Session, React Smart Session, and future cross-session consumers should
resolve session identity through the PE workspace/session association read path.
The association must be deterministic and idempotent across hook-first,
transcript-first, partial JSONL, duplicate/replayed evidence, app restart,
resume, and multiple concurrent sessions. User-facing Session states should
distinguish unsupported/no-agent, awaiting first prompt, association pending,
projection pending, failures, and available data; detailed diagnostics should
carry stage/reason identifiers without prompt contents.

Workspace prompt resource discovery is implemented for Workspace Display
Current State. Submitted prompts, stored submitted prompts used for idempotent
backfill, PR titles, and PR branches now share one extraction/linking boundary
for Linear issue IDs and issue URLs. bmux performs provider-specific extraction
and optional Linear enrichment, preserving unresolved IDs and explicit prompt
URLs when authentication or resolution fails; PE remains the durable display
fact store/projection owner, and sidebar views still render only normalized
workspace metadata. Captured agent output and initial session instructions are
not inputs yet; they should use the same boundary only after a follow-up
capture-policy and false-positive slice.

Milestone inference is implemented on branch `session-milestone-inference` and
PR #84. SessionWorkModel now exposes bounded coding-agent milestone semantics
from existing semantic inference records: plan-derived milestone collections,
prompt fallback only when no usable plan exists, reported state basis,
identity basis, evidence references, hierarchy validation, bounded omissions,
ambiguity notes, producer version, and existing semantic supersession metadata.
Provider-reported completion is not validation, merge, or acceptance proof.
Blocker and approach-change semantics are implemented by PR #85. Progress,
milestone-to-code relationships, milestone-to-architecture relationships, risk,
and scoped architecture remain future semantic slices.

Rich cross-session work-state semantics is implemented and merged through PR
#87 as the PE related-session rule-version 2 contract. `relatedSessions(...)`
now carries existing SessionWorkModel thread
intent, turn intent, current activity, milestones, blockers, approach changes,
and session phase fields into related-session briefs with source-session scope,
semantic record identity, bounded structured payloads, supporting factual
revisions, producer/confidence/specificity metadata, evidence references,
supersession status, explicit unknown/unavailable states, and partial
availability for source-history or brief-bound omissions. It still does not add
agent retrieval, automatic context injection, coordination, proactive UI,
cross-session milestone unification, semantic conflict judgments, or new
natural-language inference.

Agent-accessible cross-session retrieval is implemented locally on branch
`agent-accessible-cross-session-retrieval`. The bmux provenance CLI now exposes
`bmux provenance sessions related <pe-session-id>` and
`bmux provenance sessions collisions <pe-session-id>` over the existing public
PE `relatedSessions(...)` and `artifactCollisions(...)` reads. The commands are
explicit, bounded, database-selectable, no-socket reads with JSON and compact
localized text output. They preserve source revisions, semantic field
availability, evidence references, repository/worktree/branch/HEAD boundaries,
unknown/partial/omitted states, and the collision limitation that candidates
start from the target session's recorded changed artifacts. This slice does not
add prompt injection, proactive bmux UI, agent messaging, coordination policy,
arbitrary file-history search, semantic conflict detection, raw transcript
sharing, Knowledge Compiler integration, or automatic session-id resolution.

Planning target: PE owns the `SessionWorkModel` projection for one
coding-agent session. bmux should consume PE factual projection, semantic
messages, and the revisioned `SessionWorkModel` snapshot for Smart Session
summaries. Current factual Session UI work should be treated as factual
consumer groundwork/diagnostics and data-access foundation, not the final React
Smart Session product. Use generated Project Truth for active work,
dependency-ready work, selected-next work, and safe parallel work.

Monorepo migration status: bmux is the canonical repository and PE now lives as
a package under `Packages/macOS/ProvenanceEngine`. Cross-component slices should
use one branch and one worktree unless a future release/extraction task
explicitly requires a separate PE checkout. The original PE repository remains
an archival and recovery reference until the migration is accepted.

Latest Provenance Engine semantic/cross-session retrieval verification:

- Project Truth: `./scripts/project-docs validate`, `./scripts/project-docs generate`, `./scripts/project-docs check`, and authenticated `./scripts/project-docs ci`
- Provenance Engine: `swift test --package-path Packages/macOS/ProvenanceEngine`
- CLI focus: `BMUX_SKIP_ZIG_BUILD=1 xcodebuild test -project bmux.xcodeproj -scheme bmux-unit -configuration Debug -destination 'platform=macOS' -derivedDataPath /Users/brianbusby/Library/Developer/Xcode/DerivedData/bmux-agent-accessible-cross-session-retrieval-tests -only-testing:bmuxTests/CLIProvenanceSessionOutcomeCommandTests`
- CLI help: `BMUX_CLI_BIN=/Users/brianbusby/Library/Developer/Xcode/DerivedData/bmux-agent-accessible-cross-session-retrieval-tests/Build/Products/Debug/bmux python3 tests/test_cli_contract_help.py`
- Runtime build: `./scripts/reload.sh --tag agent-accessible-cross-session-retrieval` succeeded with local build number 509 and did not launch the app.
- Dogfood: `ProvenanceRetrievalDemoSeed` seeded an isolated PE SQLite database, then the tagged app bundle CLI queried `session-retrieval-demo-b` with explicit `--database` and a forced nonexistent socket. Observed output sizes were 3,844 bytes for related text, 79,859 bytes for related JSON with `--limit 1`, 1,175 bytes for collision text, and 5,548 bytes for untouched-path collision JSON. Observed timings were `real 4.70s` for related text and `real 0.05s` for collision text.
- Regression focus: semantic inference, SessionWorkModel, Turn Outcome, Session Outcome, related-session, artifact-collision, SDK, migration, rebuild, and CLI formatting suites through the full PE package test and focused bundled CLI test.
- Guards: `python3 scripts/swift_file_length_budget.py --repo-root . --base-ref origin/main`, `git diff --check`, `./scripts/lint-pbxproj-test-wiring.sh`, `python3 scripts/check-package-resolved-policy.py`, and `python3 scripts/check-workspace-package-groups.py --check`.

Runtime tests and tagged reloads are required for production CLI behavior
changes. Use the tagged app bundle CLI or a launched tag-bound helper with an
explicit test database; do not test these retrieval reads against the production
database or the ambiguous `/tmp/bmux-cli` symlink.

Codex transcript importer verification is covered by the
`WorkProvenanceStoreTests` suite in the `bmux-unit` scheme.

Known local quirk: the normal Xcode app build script can fail while building the
Ghostty CLI helper with Zig unresolved macOS symbols on this machine. The focused
test used the repo-supported `BMUX_SKIP_ZIG_BUILD=1` stub path. The tagged
reload succeeded through `reload.sh`, which automatically skipped the local
Ghostty CLI helper build for this macOS SDK/Zig combination.
Additional local quirk: `cd agent-chat && bun x tsc --noEmit` currently fails
on `adapters/lines.ts` because `ReadableStream<Uint8Array<ArrayBufferLike>>`
lacks an async iterator in the active TypeScript library environment. The
focused Codex telemetry test still passes.

## Identity linkage fixture verification

The monitor-transcript plus identity-only hook regression now observes
the full factual projection at producer completion under its original one-second
bound and closes the owned SQLite graph before removing its files. The six
factual/import assertions and separate display-projection case remain unchanged.
After AD7 timed out, build-801 controls prove timely result preservation across
delayed consumption and retain late/missing/cancellation failures. Historical AD
phase attribution and integrated macOS 15 verification remain pending. This is
fixture lifecycle maintenance, not a new provenance capability or phase transition.
See the identity-only completion evidence in
[CI runners](../ci-runners.md#identity-only-session-linkage-completion) and the
`prompt_session_link_completion_fixture_verification` Project Truth caveat.

## Current Handoffs

- Project Truth: `docs/handoffs/latest.md`
- Execution telemetry: `docs/execution-telemetry/handoffs/latest.md`

## Historical Evidence

Historical slice details remain in:

- `docs/context-efficiency/integration/provenance-engine-adoption-history.md`
- `docs/context-efficiency/integration/provenance-engine-adoption.md`
- `docs/execution-telemetry/implementation-status.md`
- `docs/execution-telemetry/handoffs/`
