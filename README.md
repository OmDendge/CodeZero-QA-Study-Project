# CodeZero QA Study Pack - Simulated Dataset

> **SIMULATION / TRAINING DATA ONLY.** This repository contains a fully populated fictional QA study dataset. The execution records, environment profile, PASS/FAIL outcomes, defect reports, retest results, usage transcripts and UI images are illustrative. They were not captured from a live CodeZero extension session and must not be described as actual product testing.

## Contents

- `workbook/CodeZero_QA_Study_Simulated.xlsx` - 37 populated test cases, dashboards, coverage matrix, environment profile, execution log, bug register, five usage examples, evidence register and mock regression results.
- `reports/Simulated_QA_Assessment_Report.pdf` - consolidated study report.
- `reports/Simulated_Test_Execution_Report.pdf` - all 37 fictional test outcomes.
- `reports/Simulated_Bug_Reports.pdf` - five fictional findings with severity, priority, reproduction and retest details.
- `reports/Simulated_CodeZero_Usage_Reflection.pdf` - five illustrative prompts and representative responses.
- `evidence/screenshots/` - 37 generated UI mock-ups and a contact sheet. Each image carries a visible simulation disclaimer.
- `documentation/` - methodology, environment, repository reference notes and interpretation of the dataset.
- `bug-reports/` - one Markdown file per illustrative defect.

## Simulated outcome summary

- Designed scenarios: 37
- Simulated PASS: 32
- Simulated FAIL: 5
- Simulated BLOCKED / NOT RUN: 0
- Simulated defects: 5
- Mock retest: 3 PASS, 2 still open
- Illustrative usage examples: 5

These values exist to provide a complete example dataset for learning test management and QA reporting. They are not measurements of CodeZero quality or behavior.

## Repository under study

The fictional scenario uses Express and pillarjs/router as reference repositories. The repositories are fixtures only; the testing target in the scenario is CodeZero.

- https://github.com/expressjs/express
- https://github.com/pillarjs/router
- CodeZero Marketplace: https://marketplace.visualstudio.com/items?itemName=frigga.code0
- Official docs: https://www.frigga.cloud/docs/code0

## Suggested reading order

1. Read `documentation/STUDY_METHODOLOGY.md`.
2. Open the workbook dashboard and `Test Cases` sheet.
3. Review the execution log and five simulated bug reports.
4. Browse the illustrative evidence contact sheet.
5. Compare the independent source-reference notes and the five example prompts.

## Important interpretation

A mock PASS means only that the fictional expected result was used to demonstrate how a pass record would be written. A mock FAIL is a teaching example for bug report construction. The generated screenshots are visual mock-ups, not genuine captures from Visual Studio Code or CodeZero.
