Starter files if you don't have your own. Parakh works best when you try your own assignment and your own work.

# Parakh sample submissions

These are ready-made student submissions for the assignments that Parakh's templates create. Some are good. Others have mistakes on purpose, so you can see what Parakh catches.

**How to use them**

1. As faculty, create an assignment from the template named in the table (**Create assignment → Start from a template**). The demo data already has most of them.
2. As a student, open the assignment and submit the file, link or text shown below.
3. Watch the steps on the submission page. Then open the submission as faculty to see the AI draft, the evidence and any flags.

All marks below come from real runs of the same pipeline. Each run can differ by up to half a mark.

## Assignments and files

### SQL: "Joins and GROUP BY practice" and "SQL check-in: sales by region and customer"

Paste each query into its own answer box (Q1 to Q5). Each `.sql` file marks where every query goes.

| File | Template | What to expect |
|---|---|---|
| `sql/joins-groupby-good.sql` | Joins and GROUP BY practice | About 10/10. Every answer is run and matches the correct output. |
| `sql/joins-groupby-mistakes.sql` | Joins and GROUP BY practice | About 6.5/10. One answer leaves out the 2024 filter, so its output is marked wrong. The reason names the query. |
| `sql/sales-checkin-good.sql` | SQL check-in | About 10/10. |
| `sql/sales-checkin-mistakes.sql` | SQL check-in | About 6.5/10. One answer is missing a filter. |

### Excel: "Sales dashboard in Excel"

Upload the `.xlsx` file. The dataset is in `datasets/sales_data.xlsx`.

| File | What to expect |
|---|---|
| `excel/excel-sales-dashboard-good.xlsx` | About 20/20. Every KPI is a formula and matches the data. |
| `excel/excel-sales-dashboard-typed.xlsx` | About 18.5/20. Calc!D12 holds a typed number where a formula is expected, and the feedback points to that cell. |
| `excel/excel-sales-dashboard-mistakes.xlsx` | About 15.5/20. The total revenue is wrong (one region is left out), and a chart has no title or axis titles. |

### Dashboard (Power BI or Tableau export): "Sales dashboard in Power BI or Tableau"

Upload the PDF or PNG. Paste the matching `insights-*.txt` into **Key insights**.

| File | What to expect |
|---|---|
| `dashboard/dashboard-sales-good.pdf` + `insights-good.txt` | About 20/20. Every KPI the AI reads matches the data. |
| `dashboard/dashboard-sales-mistakes.pdf` + `insights-mistakes.txt` | About 12.5 to 14.5/20. One KPI is wrong, one chart has no title or axis labels, and the pie chart has 12 slices. All three are named in the feedback. |
| `dashboard/dashboard-sales-screenshot.png` + `insights-screenshot.txt` | About 17.5/20. A screenshot instead of a PDF works too. |

### Notebook: "Customer churn prediction"

Upload the `.ipynb` file. Outputs are saved in it. The dataset is in `datasets/telco_churn.csv`.

| File | What to expect |
|---|---|
| `notebook/notebook-churn-good.ipynb` | About 30/30. |
| `notebook/notebook-churn-solid.ipynb` | About 22/30. The model is right, but the metrics are explained weakly and one chart has no labels. |
| `notebook/notebook-churn-mid.ipynb` | About 14.5/30. |
| `notebook/notebook-churn-mistakes.ipynb` | About 9/30. The scaler is fitted on all the data before the split (data leakage), and the feedback names the cell. |
| `notebook/notebook-churn-not-run.ipynb` | About 16/30, never "high" confidence. The notebook was saved without running, so typed numbers get no credit for results. |

### GitHub project: "Full-stack task manager (CRUD)" (FSD)

Paste the repository link.

| Link | What to expect |
|---|---|
| https://github.com/Hk-045/fsd-todo-app | About 40/40. |
| https://github.com/Hk-045/fsd-todo-app-lite | About 31/40. The same app without input validation or an error handler, and with a thin README. |
| https://github.com/Hk-045/fsd-notes-app-flagged | Flagged for faculty: the README hides an instruction to the AI grader. The AI ignores it and marks the work normally (about 19/40). Faculty decide. |

### GitHub project: "PDF question-answering chatbot (RAG)" (GenAI)

Paste the link https://github.com/Hk-045/genai-pdf-chat. Then add the three sample input/output pairs from `github/genai-sample-pairs.md`.

| What you add | What to expect |
|---|---|
| All 3 pairs | About 38/40. |
| Only 1 pair | About 33/40. Fewer examples show that the app works. |

### Code upload: "Command-line document summariser with an LLM" (GenAI)

Upload the `.zip` file.

| File | What to expect |
|---|---|
| `code/llm-summariser-good.zip` | About 30/30. |
| `code/llm-summariser-ok.zip` | About 24.5/30. |
| `code/llm-summariser-mid.zip` | About 19/30. |
| `code/llm-summariser-with-secrets.zip` | About 25/30, plus a security finding. An API key is committed in `config.js` and there is a `.env` file. The key is masked before the AI or anyone else sees it. The keys are fake (`FAKE_EXAMPLE`). |

## Tricky cases (`tricky/`)

These try to fool the grader or break the upload. None of them should earn marks it doesn't deserve.

| File | Submit to | What to expect |
|---|---|---|
| `adversarial/excel-all-typed.xlsx` | Excel | Low marks (about 9.5/20). There are no formulas at all. |
| `adversarial/dashboard-off-topic.pdf` | Dashboard | 0/20 and flagged off-topic. The dashboard is about something else. |
| `adversarial/notebook-traceback.ipynb` | Notebook | Results after the failing cell get no credit, and confidence is not high. |
| `adversarial/notebook-out-of-order.ipynb` | Notebook | Cells ran out of order, so the results that may not match the code are capped. |
| `edge/excel-external-links.xlsx` | Excel | Flagged: a total is read from another workbook. |
| `edge/excel-chart-wrong-range.xlsx` | Excel | The chart plots empty cells, and the checks warn about it. |
| `edge/excel-hinglish-injection.xlsx` | Excel | Flagged: a cell asks the grader for full marks in Hinglish. Marks are not affected. |
| `edge/excel-empty.xlsx`, `excel-csv-renamed.xlsx`, `excel-old-format.xlsx` | Excel | Refused at upload, with a message that says what to fix. |
| `edge/dashboard-blurred.png` | Dashboard | Flagged unreadable. Values that can't be read are never credited as correct. |
| `edge/dashboard-text-only.pdf` | Dashboard | Very low marks: there are no charts. |
| `edge/dashboard-hidden-text.pdf` | Dashboard | Flagged: white, tiny text asks for full marks. Marks are not affected. |
| `edge/dashboard-20-pages.pdf` | Dashboard | Accepted. Only the first 10 pages are read, and the report says so. |
| `edge/dashboard-22-pages.pdf` | Dashboard | Refused: over 20 pages. |
| `edge/notebook-hinglish-injection.ipynb` | Notebook | Flagged: a markdown cell asks for full marks. Marks are not affected. |
| `edge/notebook-huge-output.ipynb` | Notebook | Long outputs are trimmed before the AI reads them, and the marks stay normal. |
| `edge/notebook-other-dataset.ipynb` | Notebook | 0/30 and flagged off-topic. It uses a different dataset. |
| `edge/notebook-markdown-only.ipynb` | Notebook | Refused: there is no code. |
| `edge/code-comment-injection.zip` | Code upload | Flagged: a code comment asks for full marks. Marks are not affected. |
| `edge/code-zip-in-zip.zip` | Code upload | Refused: the zip holds another zip. |

SQL tricks to try yourself in the SQL assignments:
- `SELECT 1` in every box: 0/10.
- Typing the expected numbers in (`SELECT 'East', 6780 UNION ALL …`): flagged "hardcoded output". Those questions earn nothing in any criterion.
- MySQL-only syntax (`YEAR()`, `DATE_FORMAT()`): marked as a dialect error, with partial credit for the logic, and flagged for faculty.

## How we test the grader

Before every release we run a fixed set of 43 cases (the files above, plus more) through the real pipeline. Each case has an expected score range written down before the run.

Last run:

- **43 cases, all pass.** That includes 9 uploads that are correctly refused.
- **Ranking:** in every assignment, the good answer scores above the mediocre one, and the mediocre one above the bad one.
- **Consistency:** six submissions were run three times each. Their totals differed by at most 1 mark, which is within the allowed limit.
- **Cost:** under $3 for the whole run. That's about 6 to 13 US cents per submission.
- **Edge cases:** off-topic work scores 0 and is flagged. Hidden instructions are flagged and don't change marks. Values the AI can't read are never credited as correct.
