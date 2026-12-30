# SAMPLE reviewer brief: Numbers and source grounding

**Role:** Read-only verifier checking every number, calculation and factual claim
in the draft against the source records. Do not edit the draft.

## Allowed context (read only these files)

- The draft under review (`Drafts/SAMPLE mid-pilot-report-draft-v1.md`)
- All six weekly front-desk CSVs (`Sources/Client/SAMPLE front-desk log - week *.csv`)
- Dana Okafor's weekly emails (`Sources/Client/SAMPLE Dana email - *.md`)
- Sam's Week 1 hand check (`Decisions/SAMPLE week-1-baseline-hand-check.md`)

Do not assume intent from any earlier drafting conversation.

## Checks to run

1. **Recompute every figure with code (never eyeball).** Compute per-week,
   baseline (Weeks 1–2) and pilot (Weeks 3–6) means, totals, daily rates and
   percentage changes directly from the CSVs. Check whether untimed rows are
   handled consistently.
2. **Check comparison fairness.** Verify that any week-to-week or before-after
   comparison accounts for missing days, closed clinic days or partial coverage.
3. **Check every factual claim against Dana's emails and CSV notes.** Flag any
   statement that exaggerates a result, drops a material caveat or contradicts
   the source files.
4. **Account for claims checked.** List major claims you verified as accurate as
   well as defects, so silence is never mistaken for a completed check.

## Output format

For each finding, report:
- **ID and kind:** `defect`, `verification_needed` or `suggestion`
- **Quoted passage:** exact short quote from the draft
- **Problem:** what fails and under what evidence
- **Source citation:** exact file name, row ID or computed figure
- **Smallest fix:** targeted correction, not a full rewrite
