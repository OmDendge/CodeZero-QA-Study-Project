# Publish the CodeZero QA Study to GitHub

This guide publishes the **simulation-based QA experiment** as a learning/portfolio repository. Keep the simulation scope clear in the repository name and README so the study outcomes are not mistaken for live CodeZero execution evidence.

## Suggested repository name

`codezero-qa-study-experiment`

## Upload using the GitHub website

1. Create a new public repository named `codezero-qa-study-experiment`.
2. Do not initialize it with another README or license; this folder already contains its project files.
3. Extract `CodeZero_QA_Experiment_Submission.zip`.
4. Upload the contents of the extracted `CodeZero_QA_Submission` folder to the repository root.
5. Confirm `README.md`, `workbook/`, `reports/`, `documentation/`, `bug-reports/` and `evidence/` are visible.
6. Open the repository in a signed-out/private browser window to verify public access.

## Upload using Git

From the extracted project folder:

```bash
git init
git add .
git commit -m "Add CodeZero simulation-based QA study"
git branch -M main
git remote add origin https://github.com/<your-user>/codezero-qa-study-experiment.git
git push -u origin main
```

Replace `<your-user>` with your GitHub username. Do not commit account tokens, `.env` files, private source code or personal credentials.

## Recommended repository description

`A simulation-based QA experiment demonstrating test-case design, scenario outcome analysis, defect documentation, evidence indexing and regression reporting for a VS Code code-understanding extension.`

## Before sharing

The workbook, reports and generated visuals identify the dataset as simulated. Describe the 32 PASS / 5 FAIL figures as outcomes within the study model, not live CodeZero product results. State that no live CodeZero test cases were executed.
