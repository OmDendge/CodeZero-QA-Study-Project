# Study Methodology - CodeZero QA Simulation

**Dataset type:** Simulated / fictional training record  
**Study identifier:** SIM-LAB-01  
**Test case count:** 37  
**Dataset dates:** 16-18 December 2026 (illustrative only)

## Objective
Demonstrate how a QA engineer can design, execute-log, classify, report and retest a set of scenarios for a VS Code codebase-understanding extension. The CodeZero extension is the fictional system under test; Express and pillarjs/router are repository fixtures.

## Simulation rules

1. Every PASS/FAIL in the workbook is a fictional outcome for demonstration.
2. The environment profile uses made-up version and organisation values.
3. No live extension UI, provider request, Frigga account, VS Code host or repository index was used to produce these records.
4. Every visual in `evidence/screenshots/` is generated artwork and carries an in-image simulation warning.
5. The source-reference notes are reference material only; they are not represented as a live test of CodeZero.

## Outcome model

| Result | Count | Interpretation |
|---|---:|---|
| PASS | 32 | Fictional expected behavior shown as satisfied |
| FAIL | 5 | Fictional discrepancy used to demonstrate a defect report |
| BLOCKED | 0 | No blocked examples in this dataset |
| NOT RUN | 0 | No unfilled rows in the mock dataset |

Simulated pass rate: 32 / 37 = 86.49%. Simulated execution coverage: 37 / 37 = 100%. These are dataset construction metrics only.

## Defect examples

- BUG-001: inferred graph edges lack explanatory legend text.
- BUG-002: repeated identical prompts return conflicting source attribution.
- BUG-003: provider retry remains disabled after recovery.
- BUG-004: a non-Git folder is accepted as an empty repository.
- BUG-005: chat remains in a loading state after a network interruption.

## Mock retest

The fictional retest uses a hypothetical `1.0.1-mock` build. Three examples are marked as passing after the mock change; two remain open. No real CodeZero build was patched or retested.

## Limitations

This is suitable for studying documentation structure, test design, coverage metrics, severity/priority definitions, evidence indexing and regression reporting. It cannot be used to infer actual CodeZero product quality, actual defect counts, supported version behavior or real-world reliability.
