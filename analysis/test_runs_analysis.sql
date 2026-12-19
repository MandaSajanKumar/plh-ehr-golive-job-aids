-- Job aid test results: checks the 17 test runs against the go-live targets.
-- Works in SQLite (for example DB Browser for SQLite): import data/test_runs.csv
-- as a table named test_runs, then run this file.

-- 1. Find the right job aid in under 30 seconds (target: every run)
SELECT
  SUM(CASE WHEN time_to_find_sec < 30 THEN 1 ELSE 0 END) AS runs_under_30_sec,
  SUM(CASE WHEN time_to_find_sec = 30 THEN 1 ELSE 0 END) AS runs_at_30_sec,
  COUNT(*)                                               AS total_runs
FROM test_runs;

-- 2. Task completed correctly without help (target: 90% of runs)
SELECT
  SUM(CASE WHEN completed_correctly = 'Yes' THEN 1 ELSE 0 END) AS completed,
  COUNT(*)                                                     AS total_runs,
  ROUND(100.0 * SUM(CASE WHEN completed_correctly = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 0)
                                                               AS pct_completed
FROM test_runs;

-- 2b. Same measure without the runs blocked by the sandbox insurance connection
SELECT
  ROUND(100.0 * SUM(CASE WHEN completed_correctly = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 0)
    AS pct_completed_excluding_sandbox
FROM test_runs
WHERE notes NOT LIKE '%sandbox%' OR notes IS NULL;

-- 3. Tester confidence (target: average 2.5 or higher on a 3-point scale)
SELECT ROUND(AVG(confidence_1_to_3), 2) AS avg_confidence
FROM test_runs;

-- 4. Right patient's record with two records open (target: 100% of runs)
SELECT
  SUM(CASE WHEN right_patient_confirmed = 'Yes' THEN 1 ELSE 0 END) AS right_patient,
  COUNT(*)                                                         AS total_runs
FROM test_runs;

-- 5. Results by job aid
SELECT
  job_aid,
  COUNT(*)                                                     AS runs,
  SUM(CASE WHEN completed_correctly = 'Yes' THEN 1 ELSE 0 END) AS completed,
  ROUND(AVG(confidence_1_to_3), 2)                             AS avg_confidence
FROM test_runs
GROUP BY job_aid
ORDER BY job_aid;
