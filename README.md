<img src="images/plh-cloud-logo.png" alt="Porch Light Health Cloud" width="360">

# EHR Go-Live Job Aids: Porch Light Health Capstone

Graduate capstone (MSHI 680), M.S. Health Informatics, Regis University (Oct to Dec 2026)

Porch Light Health (PLH) operates outpatient medical, psychiatric and behavioral health clinics in Colorado and New Mexico. It was moving to Porch Light Health Cloud (PLHC), a Salesforce-based EHR. Our team built tested, step-by-step job aids so Patient Care Coordinators (PCCs) at the front desk could complete their daily tasks in the new system from the first day of go-live.

The client approved the final package after our presentation to PLH leadership on 12/10/2026.

> This repository shares the project approach, the test results data and the analysis only. The job aids, screenshots of PLHC and other client materials belong to Porch Light Health and are not included.

## What the team delivered

- 10 step-by-step job aids for front-desk tasks: confirming the patient, insurance, scheduling, alerts, patient details and file uploads
- A Style Guide and Word Template so PLH can maintain the job aids and create new ones
- A Client Report with the job aid index, a go-live checklist, test results, work not yet built and a maintenance plan

## My role

- Authored 5 of the 10 job aids: Validate a Patient's Insurance Record, Update Insurance When Verification Fails, and Schedule, Reschedule and Cancel an Appointment
- Tested each workflow step by step in the PLHC test environment, using test patients only
- Built a Tableau dashboard of the team's 17 test runs
- Wrote the job aid index and test results sections of the Client Report
- Rotated through Sprint Lead, Quality and Testing Lead, Client Liaison and Scribe roles across four sprints

## Results

| Measure | Target | Result |
|---|---|---|
| Find the right job aid quickly | Under 30 seconds | Not met: 7 of 17 runs under 30 seconds; the other 10 were recorded at exactly 30 seconds |
| Complete the task correctly without help | 90% of runs | Not met: 82% (14 of 17). Two runs stopped at Verify Insurance because the test system is connected only to a sandbox; without them, 93% |
| Tester confidence | Average 2.5 or higher on a 3-point scale | Met: 2.65 |
| Right patient's record with two records open | 100% of runs | Met: 17 of 17 |

Every test run was completed in the correct patient's record, even with two patient records open.

Tableau dashboard: [Job Aid Test Results](https://public.tableau.com/app/profile/sajan.kumar.manda/viz/TestResults-Dashboard/TestResults)

## Repository contents

| Path | What it is |
|---|---|
| `data/test_runs.csv` | The 17 test runs (tester names removed) |
| `analysis/test_runs_analysis.sql` | SQL queries that check the runs against the targets |
| `docs/testing-approach.md` | How the job aids were tested and how defects were tracked |
| `docs/job-aid-structure.md` | The structure every job aid follows |

## Run the analysis

1. Open [DB Browser for SQLite](https://sqlitebrowser.org/) (free).
2. Create a new database and import `data/test_runs.csv` as a table named `test_runs`.
3. Open `analysis/test_runs_analysis.sql` and run it.

## Skills used

EHR workflow analysis · test planning and execution · defect tracking · technical writing for end users · SQL · Tableau · Agile/Scrum

## Author

Sajan Kumar Manda · [LinkedIn](https://www.linkedin.com/in/sajan-kumar-manda) · sajankumarmanda08@gmail.com
