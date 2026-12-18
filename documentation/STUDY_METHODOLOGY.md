# Study Methodology - Simulation-Based CodeZero QA Experiment

**Study type:** Simulation-based QA experiment  
**Study identifier:** SIM-LAB-01  
**Scenario count:** 37  
**Scenario timestamps:** 16-18 December 2026 (constructed study timestamps)

## Objective

Demonstrate a structured QA workflow for a VS Code code-understanding extension: designing test scenarios, recording scenario outcomes, classifying modeled defects, organizing evidence references, calculating study metrics and documenting a hypothetical retest cycle.

The scenarios are written around CodeZero functionality. Express and pillarjs/router are repository reference fixtures used to provide source-code context; their repository behavior is not being reported as CodeZero test evidence.

## Study design and data boundaries

1. The 37 PASS/FAIL entries are outcomes in a constructed simulated dataset.
2. The environment profile, version labels, organization, provider/model details and timestamps are study parameters, not readings from a candidate workstation or live account.
3. No live CodeZero extension session, provider request, Frigga account, VS Code host or authenticated repository index was used to produce the scenario records.
4. The 37 visuals are generated simulation assets. They are not screenshots captured from the CodeZero extension.
5. Source-reference notes and the product-documentation review are desk-research material, not live product-test results.
6. The regression section models how retests could be documented. No CodeZero release was modified and no product fix was verified.

## Scenario outcome summary

| Result | Count | Meaning within this study |
|---|---:|---|
| PASS | 32 | Modeled expected behavior recorded as satisfied in the simulated scenario |
| FAIL | 5 | Modeled discrepancy used to demonstrate defect analysis and reporting |
| BLOCKED | 0 | No blocked scenario is represented in this dataset |
| NOT RUN | 0 | All 37 designed scenarios have a populated simulated outcome |

**Simulated pass proportion:** 32 / 37 = 86.49%.  
**Scenario-record completeness:** 37 / 37 = 100%. This measures whether each designed scenario has a populated study outcome; it is not live execution coverage.

**Live CodeZero execution:** 0 test cases.

## Defect scenarios

- BUG-001: inferred graph edges lack explanatory legend text.
- BUG-002: repeated identical prompts return conflicting source attribution.
- BUG-003: provider retry remains disabled after a modeled recovery.
- BUG-004: a non-Git folder is represented as an empty repository.
- BUG-005: a chat request remains in a loading state after a modeled network interruption.

These are simulated defect scenarios, not confirmed defects in the CodeZero product.

## Hypothetical retest cycle

The study models a hypothetical `1.0.1` build. Three defect scenarios are marked as passing after the modeled change; two remain open. This is a regression-documentation exercise only. No real CodeZero build was patched or retested.

## Limitations

The dataset is suitable for reviewing test design, outcome logging, scenario-record completeness, pass-rate calculations, severity/priority definitions, evidence indexing and regression-report structure. It cannot establish actual CodeZero quality, real defect counts, compatibility, supported version behavior or live reliability.
