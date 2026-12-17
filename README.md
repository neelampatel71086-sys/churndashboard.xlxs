# churndashboard.xlxs
Customer Churn Analysis Dashboard (ChurnDashboard-v2.xlsx)
​Overview
​This Excel workbook analyzes customer churn for a subscription-based fitness and wellness service (yoga, gym, nutrition) using a dataset of 5,000 customers (CustomerSubscriptions.csv). It is designed as part of the practical exam: "Turning Losses into Loyalty: Analyzing Churn Risk in Subscription-Based Services."
​Workbook Structure
​1. Dashboard
​The main presentation sheet containing the executive summary KPIs and all required visualizations:
​KPI Cards:
​Total Customers: 5,000
​% Churned: 34.22%
​Avg Feedback Score: 6.44 / 10
​Avg Days Since Last Login: 71.3 days (anchored to 2026-12-17)
​Charts:
​Donut Chart: Active vs. Churned customers distribution
​Bar Chart: Churn rate (%) by SubscriptionType (Monthly, Quarterly, Yearly)
​Line Chart: Monthly churn trend based on SubscriptionDate
​Scatter Plot: FeedbackScore vs. TotalSessions split by Active and Churned status
​2. Calculations
​Contains live Excel formulas (COUNTIF, COUNTIFS, and percentage ratios) that dynamically aggregate data from the Data sheet to power every chart and KPI on the Dashboard sheet. No summary values are hardcoded.
​3. Data
​Contains all 5,000 raw records with frozen header panes and auto-filters enabled, plus three calculated helper columns:
​AgeGroup: Buckets customers into 18-25, 26-35, 36-45, 46-55, and 56+.
​DaysSinceLastLogin: Calculates inactivity duration relative to the reference date (2026-12-17).
​Status: Converts the binary IsChurned flag (0 / 1) into readable labels (Active / Churned).
​Key Insights from the Data
​Subscription Plan Stickiness: Monthly subscribers churn at a much higher rate (46.41%) compared to Quarterly (27.63%) and Yearly (16.77%) members.
​Engagement & Attendance: Active customers attend an average of 28.21 sessions, whereas churned customers average only 5.96 sessions.
​Feedback & Satisfaction: Active customers give an average feedback score of 7.60, compared to 4.23 among churned customers.
​Age Demographics: The 18-25 age group shows the highest churn rate (43.51%), while the 46-55 group is the most loyal (26.83% churn).
​How to Use
​1. Open ChurnDashboard-v2.xlsx in Microsoft Excel (2016 or later) or LibreOffice Calc.
​2. Navigate to the Dashboard tab to view KPIs and charts.
​3. To inspect or filter individual customer records, switch to the Data tab and use the column filter dropdowns.
​4. (Optional) To add interactive slicers, convert the data range on Data to an Excel Table (Ctrl + T), link PivotTables, and insert slicers for SubscriptionType, Gender, and AgeGroup.
​Related Submission Files
​ChurnAnalysis.sql — SQL script containing all 7 analysis queries
​ChurnDashboard-v2.xlsx — This Excel dashboard workbook
​ChurnSummary.txt — Summary of key insights and retention recommendations
