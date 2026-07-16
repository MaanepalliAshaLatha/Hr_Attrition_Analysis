👥 HR Attrition Analysis Dashboard<br>
Tools: MySQL, Power BI<br>
Dataset: 1,470 employees | 16% overall attrition rate<br><br>

📌 Business Problem<br>
The company has a 16% overall attrition rate (237 of 1,470 employees).
This analysis identifies which departments, roles, and conditions drive attrition beyond the company average, and determines whether attrition stems from a single factor or from overlapping risk factors combining together.<br><br>

❓ Key Questions<br>
• Which departments and roles have the highest attrition, and is low salary the common driver?<br>
• Does overtime independently increase attrition risk, and by how much?<br>
• How does work-life balance relate to attrition, and are there any anomalies in that relationship?<br>
• Does job satisfaction show a consistent inverse relationship with attrition?<br>
• Do risk factors compound — does attrition escalate when multiple negative conditions overlap in one employee?<br><br>

📊 Key Insights<br>
• Sales Representatives show the highest attrition of any role among low-salary employees — 41% (81 employees), driven by low pay combined with target pressure. Sales is also the highest-attrition department overall (20.63%).<br>
• Freshers show the highest attrition rate at 47%, tied to the lowest average salary (₹2,427). Attrition drops consistently as salary rises with experience, down to 11% among Professionals.<br>
• Employees working overtime have a 31% attrition rate vs 10% for those who don't — roughly 3x higher risk, independent of any other factor.<br>
• Poor work-life balance drives high attrition (31% at the lowest level), but an anomaly at the highest WLB level (18%, up from 14%) is hypothesized to be salary-linked — flagged as unconfirmed due to a small sample size (27 employees).<br>
• Attrition compounds when risk factors stack: OverTime alone (31%) → OverTime + Low Salary (43%) → OverTime + Low Salary + Experienced (52%).<br><br>

💼 Business Recommendations<br>
• Revise Sales Representative compensation to align with target pressure and reduce role-specific turnover.<br>
• Provide additional compensation or benefits to employees working overtime to offset attrition risk.<br>
• Align pay with performance and satisfaction — low job satisfaction combined with low salary drives a 31% attrition rate.<br>
• Support work-life balance actively; investigate the salary-driven anomaly at the highest WLB level with a larger sample before acting on it further.<br><br>

📈 Approach<br>
• Queried 1,470 employee records using MySQL (CASE WHEN, GROUP BY, aggregate functions, HAVING clauses for sample-size filtering).<br>
• Verified every dashboard measure against SQL output before trusting it — caught and corrected multiple DAX filter-context errors (e.g. ALLEXCEPT usage) where a measure's denominator was silently inheriting the wrong filter from a chart's legend.<br>
• Applied sample-size discipline throughout: flagged and excluded findings built on very small subgroups (e.g. 9–19 employees) even when the headline percentage looked dramatic, to avoid overstating unreliable patterns.<br>
• Built a 3-page Power BI dashboard (Overview, Role & Salary Analysis, Other Impacts Analysis) with DAX measures, 100% stacked bar charts, a ribbon chart, and a funnel chart to visualize compounding risk.<br><br>

📁 Repository Structure<br>
• HR_Attrition_Project_Summary.docx<br>
• Hr_Attrition_Data.xlsx<br>
• Hr_Attrition_Queries.sql<br>
• Dashboard/ (Power BI file + exported page images)<br>
• README.md → Documentation
