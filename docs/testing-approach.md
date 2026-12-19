# Testing Approach

## Environment and data

- All testing was done in the PLHC test environment.
- Test patients only. No real patient data was used at any point.

## Who tested

Each job aid was tested by a teammate who did not build it (cross-testing), so the builder's knowledge could not fill gaps in the instructions.

## What each test run measured

| Measure | How it was recorded | Target |
|---|---|---|
| Time to find | Seconds from the job aid folder to opening the right job aid | Under 30 seconds |
| Completed correctly | Yes, With help, or No | 90% of runs without help |
| Confidence | Tester's rating: 1 = defects to address, 2 = needs review, 3 = ready for handoff | Average 2.5 or higher |
| Right patient | Task done in the correct record with two patient records open | 100% of runs |

Every run used two patient records open at once, because working in the wrong patient's record was the highest-risk error at the front desk.

## Defect tracking

Every problem found went into a shared defect log with:

- the job aid affected, severity (Minor, Major, or System Issue)
- an owner for the fix, and who retested it
- a status (Closed, or Sent to Client for system issues)

System problems that were not job aid errors, such as Verify Insurance not finishing in the sandbox, were logged as system issues and sent to the client instead of being "fixed" in the job aid.

## After testing

The job aids were corrected after testing. The final report includes a go-live checklist telling PLH exactly what to check in each job aid in the live system before go-live.
