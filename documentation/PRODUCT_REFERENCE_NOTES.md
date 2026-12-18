# Official CodeZero Product Reference Notes

**Reviewed:** 2026-12-18  
**Purpose:** Ground expected behaviour in Frigga's current public documentation. These references describe intended product workflows; observed behaviour must still be tested in the installed extension.

| Ref | Official source | Product behaviour relevant to this assessment |
|---|---|---|
| DOC-01 | [Marketplace listing](https://marketplace.visualstudio.com/items?itemName=frigga.code0) | CodeZero installs as `frigga.code0`, opens from the VS Code Activity Bar, supports Frigga sign-in/OTP/organisation selection, adds local checkouts from Files, and offers OpenRouter or supported local-agent providers. It documents Code Graph, Feature Mapping, Chat, Git Tree, Plans/Tasks and modes. |
| DOC-02 | [Install and connect](https://www.frigga.cloud/docs/code0/install-and-connect) | VS Code 1.90.0+; install an agent if agent turns are needed; Code Graph/Git/repository browsing/feature view can work without one; Frigga sign-in and separate seat entitlement. |
| DOC-03 | [How CodeZero works](https://www.frigga.cloud/docs/code0/how-code0-works) | CodeZero supplies context and structured workflows around a coding agent; the agent is responsible for execution. |
| DOC-04 | [Explore the Code Graph](https://www.frigga.cloud/docs/code0/code-graph) | Modules/Files levels, grouping, repository filters, third-party package/data-layer filters; dashed edges indicate inferred service calls. |
| DOC-05 | [Trace a product feature](https://www.frigga.cloud/docs/code0/feature-mapping) | Functions/Feature Mapping shows Entry, Goes Through, Reads/Writes and another repository where relevant; feature naming uses the configured coding agent. |
| DOC-06 | [Ask about your codebase](https://www.frigga.cloud/docs/code0/chat) | Chat uses available repository context; prompts should name the target system/repository when spanning areas. |
| DOC-07 | [Choose an execution mode](https://www.frigga.cloud/docs/code0/execution-modes) | Auto, Planned and Normal modes; `/plan` forces planning in Auto and `/quick` forces a direct change; plan phases/tasks and review/approval flow. |
| DOC-08 | [Use Coffee Mode](https://www.frigga.cloud/docs/code0/coffee-mode) | Coffee Mode requires an approved plan on the current tab and answered clarification questions; safety boundaries prevent commits/pushes and destructive Git operations while unattended. |
| DOC-09 | [Work with Git visually](https://www.frigga.cloud/docs/code0/git-tree) | Git Tree shows branches, commits and working-tree changes; Compare and Blame actions are documented, along with common Git actions. |
| DOC-10 | [Work across repositories](https://www.frigga.cloud/docs/code0/multi-repository) | Repositories must be added and indexed; conversations remain repository-scoped, but cross-repository context is available within each conversation. |
| DOC-11 | [Troubleshooting](https://www.frigga.cloud/docs/code0/troubleshooting) | Recovery guidance for organisation visibility, authentication, provider/context issues, indexing, Git history and Coffee Mode prerequisites. |

## Testing interpretation

1. Treat explicit documented behaviour as the basis of functional pass/fail expectations.
2. Treat undocumented UI details as exploratory observations. Do not mark a test failed solely because an undocumented label, layout or workflow differs from an assumption in a draft test case.
3. Before classifying a cross-repository Chat failure, confirm both repositories belong to the same organisation, indexing is complete, the correct repository conversation is active, and the prompt names the other repository.
4. For AI accuracy, retain the exact prompt, raw output, provider/model, commit hash and independent source check. Reproduce material wrong claims before raising a defect.
5. Use the vendor's CodeZero Output channel and timestamps to distinguish product errors from provider, network, authentication, local CLI or environment issues.

## Current Marketplace review notes (2026-12-18)

The current Marketplace listing is the primary source for product terminology and workflow assumptions. It identifies the Marketplace product as CodeZero while retaining the extension ID `frigga.code0`. It describes: VS Code 1.90+; Frigga account and organisation setup; the OpenRouter route or supported agent CLI choices; Files-view local checkout addition; Code Graph; Functions; Git Tree; Plans and Tasks; Normal, Auto, Planned and Coffee modes; repository-scoped conversations with organisation-wide context; CodeZero Output-channel logging; and provider / organisation / indexing troubleshooting.

The published listing currently names the following provider CLI commands: `claude`, `codex`, `copilot`, and `cursor-agent`. It also states GitHub Copilot CLI 1.0.113 or newer when Copilot is used. Confirm these values on the day of actual test execution because Marketplace and documentation content may change.

Important test interpretation: CodeZero does not read remote GitHub-hosted source merely from a URL. The user adds a local checkout through the Files view. The index is described as a snapshot of committed code; uncommitted/current branch content is read from the working tree. Cross-repository Chat requires repositories to be added and indexed in the same organisation. These statements informed the preconditions and error-isolation steps in the test cases.
