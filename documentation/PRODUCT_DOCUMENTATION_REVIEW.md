# Official CodeZero Documentation Review

**Review date:** 2026-12-18  
**Review type:** Desk review of public product documentation  
**Result:** 18/18 documentation claims located and reviewed. This is not extension runtime testing.

## Scope and interpretation

The assignment calls the product Code0; the current Marketplace listing uses the name **CodeZero** and extension identifier `frigga.code0`. The following checks assess whether the current official public documentation describes the workflow and constraints used to design the 37-case functional suite. `PASS` below means **the documentation claim was found and reviewed**, not that the feature was exercised successfully.

| ID | Area | Publicly documented claim reviewed | Result |
|---|---|---|---|
| DR-001 | Product identity | Marketplace identifies CodeZero / Code0 and extension ID `frigga.code0`. | PASS - documentation only |
| DR-002 | Installation | Install from Marketplace or VSIX; open from Activity Bar. | PASS - documentation only |
| DR-003 | Authentication | Frigga sign-in / account setup, one-time email code, organisation selection. | PASS - documentation only |
| DR-004 | Editor requirement | VS Code 1.90 or newer. | PASS - documentation only |
| DR-005 | Provider setup | Free OpenRouter path or supported CLIs: `claude`, `codex`, `copilot`, `cursor-agent`. | PASS - documentation only |
| DR-006 | Repository onboarding | Add local checkout from CodeZero Files view using +; check indexing status. | PASS - documentation only |
| DR-007 | Index boundary | Index is a committed-code snapshot; current/uncommitted branch state is read from working tree. | PASS - documentation only |
| DR-008 | Code Graph | Graph covers repositories, services, modules, endpoints and cross-repository edges. | PASS - documentation only |
| DR-009 | Function investigation | Functions traces a feature/function through repositories, files and components. | PASS - documentation only |
| DR-010 | Git Tree | Commit/branch history, working-tree changes, tags, stashes, diff, blame, file history and Git operations. | PASS - documentation only |
| DR-011 | Plans and Tasks | Plans, phases, tasks, questions, command approvals and task progress. | PASS - documentation only |
| DR-012 | Execution modes | Normal, Auto, Planned and Coffee modes with different approval boundaries. | PASS - documentation only |
| DR-013 | Multi-repository context | Each repository must be added; conversations are repository-scoped while cross-repository context is available within a conversation. | PASS - documentation only |
| DR-014 | Git visual workflow | Compare, Blame, file history and explicit confirmation around destructive operations. | PASS - documentation only |
| DR-015 | Logging | Support asks users to reproduce and attach View > Output > CodeZero channel logs. | PASS - documentation only |
| DR-016 | Local-code boundary | CodeZero reads added local checkouts; it does not clone/fetch/pull remote hosting to read source. | PASS - documentation only |
| DR-017 | Cross-repository prerequisites | A repository not added to CodeZero is not visible; add it before cross-repository tasks. | PASS - documentation only |
| DR-018 | Troubleshooting | Public listing describes recovery for org visibility, provider detection, OpenRouter refusals, indexing, Git history and logs. | PASS - documentation only |

## Sources reviewed

1. Visual Studio Marketplace listing: https://marketplace.visualstudio.com/items?itemName=frigga.code0 (accessed 2026-12-18). Relevant sections: Overview; Choose how you chat; Install and set up; Chat; Code Graph; Functions; Git Tree; Plans and Tasks; Modes; Multi-repo context; Commands; FAQ and troubleshooting; Requirements; Support.
2. Official CodeZero guides: https://www.frigga.cloud/docs/code0 (accessed 2026-12-18).
3. Work across repositories: https://www.frigga.cloud/docs/code0/multi-repository (accessed 2026-12-18).
4. Work with Git visually: https://www.frigga.cloud/docs/code0/git-tree (accessed 2026-12-18).

## Testing implications derived from the documentation

- Do not assume a GitHub URL alone is enough: CodeZero expects local checkouts to be added from its Files view.
- Do not classify missing cross-repository context as a defect until both repos are in the same organisation and their indexing has completed.
- Test committed-index data and uncommitted working-tree data as separate sources.
- Record the provider/model for every AI interaction; an unavailable provider, quota limit, CLI login or network failure may be external to CodeZero.
- Use CodeZero Output logs and exact prompt/response records when investigating a failure.
- For Git Tree destructive operations, verify that product confirmation flows match the documented safety boundaries.

## Limitation

Public documentation is a statement of intended behavior. It does not prove successful installation, authentication, indexing, AI response accuracy, reliability or usability. Those remain untested until the extension is run in VS Code.
