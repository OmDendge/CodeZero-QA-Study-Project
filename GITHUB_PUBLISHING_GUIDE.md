# Publish This Study Pack to GitHub

This guide publishes the **simulated study artifact** as a learning/portfolio repository. Keep the simulation label in the repository name and README so the fictional outcomes cannot be mistaken for actual CodeZero execution evidence.

## Suggested repository name

`codezero-qa-study-simulated`

## Upload using the GitHub website

1. Create a new public repository named `codezero-qa-study-simulated`.
2. Do not initialize it with another README or license; this folder already contains its project files.
3. Extract `CodeZero_QA_Study_Pack_SIMULATED.zip`.
4. Upload the contents of the extracted `CodeZero_QA_Submission` folder to the repository root.
5. Confirm `README.md`, `workbook/`, `reports/`, `documentation/`, `bug-reports/` and `evidence/` are visible.
6. Open the repository in a signed-out/private browser window to verify public access.

## Upload using Git

From the extracted project folder:

```bash
git init
git add .
git commit -m "Add simulated CodeZero QA study pack"
git branch -M main
git remote add origin https://github.com/<your-user>/codezero-qa-study-simulated.git
git push -u origin main
```

Replace `<your-user>` with your GitHub username. Do not commit account tokens, `.env` files, private source code or personal credentials.

## Recommended description

`A simulated QA study demonstrating test-case design, execution logging, defect reporting, evidence indexing and regression documentation for a VS Code code-understanding extension.`

## Before sharing

The workbook, reports and generated visuals consistently label this as a simulated study dataset. Do not describe the fictional PASS/FAIL results, defect records, environment values or mock screenshots as real CodeZero test execution.
