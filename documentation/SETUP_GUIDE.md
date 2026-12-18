# Environment and Setup Guide

## 1. Product prerequisites

- Visual Studio Code 1.90.0 or newer (per current CodeZero documentation).
- CodeZero VS Code extension: `frigga.code0` from the [Visual Studio Marketplace](https://marketplace.visualstudio.com/items?itemName=frigga.code0).
- A Frigga account added to the intended organisation, with CodeZero access/seat entitlement.
- For AI chat and agent-assisted feature naming, configure either the free OpenRouter connection or a supported coding-agent CLI: Claude Code, OpenAI Codex, GitHub Copilot CLI or Cursor. Record exactly which provider/model is used.
- Git installed and two local public repository checkouts available.

Do not record passwords, OTP codes, API keys, session tokens or private account details in the workbook or screenshots.

## 2. Install and authenticate

1. Open VS Code → Extensions.
2. Search for `frigga.code0` / CodeZero by Frigga and install it.
3. Open CodeZero from the Activity Bar.
4. Select **Sign in with Frigga** and complete browser authentication. If prompted, create/sign in to the account, verify the email with the one-time code, and choose the intended organisation.
5. Confirm that the organisation is visible and that CodeZero access is provisioned. Authentication alone does not guarantee a product seat.
6. If sign-in or organisation selection fails, follow the official [Troubleshooting guide](https://www.frigga.cloud/docs/code0/troubleshooting) and capture the CodeZero Output channel.

## 3. Configure a provider (for AI cases)

Choose one supported option and verify it before running AI cases:

- OpenRouter: connect using CodeZero Settings or the `CodeZero: Connect OpenRouter` command, or paste a key. Do not include the key in evidence.
- Existing coding agent: make sure its CLI is installed and signed in, then verify it from a terminal. Supported commands include `claude`, `codex`, `copilot` and `cursor-agent`.

The Git/graph/repository browsing tests do not require an AI agent. Record the provider and exact model on every AI test run because results may vary by provider/model.

## 4. Prepare the fixture repositories

Run in PowerShell from a working directory of your choice:

```powershell
New-Item -ItemType Directory -Force C:\qa\codezero-repos | Out-Null
Set-Location C:\qa\codezero-repos
git clone https://github.com/expressjs/express.git
git clone https://github.com/pillarjs/router.git
```

Pin the reference commits used by the supplied source baseline (or explicitly record newer commits and refresh the baseline):

```powershell
git -C .\express checkout 43fca52d28a422c8be48fd489cbd4f2d6152bab6
git -C .\router checkout d4f4d863778a4db895b71c55aa8c26d45f61cf03

git -C .\express rev-parse HEAD
git -C .\router rev-parse HEAD
git -C .\express grep -n '"router"' package.json
```

The repository checkouts are only fixtures for evaluating CodeZero; do not report bugs in Express or router as CodeZero defects.

## 5. Add repositories to CodeZero

1. Open CodeZero's Files view.
2. Use the **+** control / **Code Zero: Add a Repository to Your Team's Graph** command.
3. Add the local Express checkout.
4. Add the local router checkout to the same organisation.
5. Check indexing status using **Code Zero: Show Indexing Status** and wait until complete before cross-repository tests.
6. Record the local paths, branches, exact commit hashes and status in the workbook's Environment sheet.

CodeZero reads local checkouts; do not expect the extension itself to clone a remote GitHub URL for you.

## 6. Capture the actual environment values

PowerShell commands:

```powershell
# VS Code version (first line)
code --version

# Installed CodeZero extension and version
code --list-extensions --show-versions | Select-String 'frigga.code0'

# Git version
git --version

# Optional Node version
node --version

# OS build
Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, OsBuildNumber, OsArchitecture

# Fixture repository state
git -C .\express branch --show-current
git -C .\express rev-parse HEAD
git -C .\router branch --show-current
git -C .\router rev-parse HEAD
```

Enter the values read from your own machine in the workbook. Never use example versions or another machine's values.
