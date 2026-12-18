 SELECT
    ->     SubscriptionType,
    ->     COUNT(*) AS Total_Customers
    -> FROM CustomerSubscriptions
    -> GROUP BY SubscriptionType;
+------------------+-----------------+
| SubscriptionType | Total_Customers |
+------------------+-----------------+
| Monthly          |            2407 |
| Yearly           |            1127 |
| Quarterly        |            1466 |
+------------------+-----------------+

SELECT
    ->     IsChurned,
    ->     COUNT(*) AS Total_Customers
    -> FROM CustomerSubscriptions
    -> GROUP BY IsChurned;
+-----------+-----------------+
| IsChurned | Total_Customers |
+-----------+-----------------+
|         0 |            3289 |
|         1 |            1711 |
+-----------+-----------------+

 SELECT
    ->     COUNT(*) AS Total_Customers,
    ->     SUM(IsChurned) AS Churned_Customers,
    ->     ROUND(SUM(IsChurned) * 100.0 / COUNT(*), 2) AS Churn_Rate
    -> FROM CustomerSubscriptions;
+-----------------+-------------------+------------+
| Total_Customers | Churned_Customers | Churn_Rate |
+-----------------+-------------------+------------+
|            5000 |              1711 |      34.22 |
+-----------------+-------------------+------------+


mysql> SELECT
    ->     SubscriptionType,
    ->     COUNT(*) AS Total_Customers,
    ->     SUM(IsChurned) AS Churned_Customers,
    ->     ROUND(
    ->         SUM(IsChurned) * 100.0 / COUNT(*), 2
    ->     ) AS Churn_Rate
    -> FROM CustomerSubscriptions
    -> GROUP BY SubscriptionType
    -> ORDER BY Churn_Rate DESC;
+------------------+-----------------+-------------------+------------+
| SubscriptionType | Total_Customers | Churned_Customers | Churn_Rate |
+------------------+-----------------+-------------------+------------+
| Monthly          |            2407 |              1117 |      46.41 |
| Quarterly        |            1466 |               405 |      27.63 |
| Yearly           |            1127 |               189 |      16.77 |
+------------------+-----------------+-------------------+------------+

SELECT *
    -> FROM CustomerSubscriptions
    -> WHERE FeedbackScore <= 2
    -> ORDER BY FeedbackScore ASC;
+------------+-------------------+------+--------+------------------+------------------+---------------+---------------+---------------+-----------+
| CustomerID | Name              | Age  | Gender | SubscriptionType | SubscriptionDate | LastLoginDate | TotalSessions | FeedbackScore | IsChurned |
+------------+-------------------+------+--------+------------------+------------------+---------------+---------------+---------------+-----------+
| CUST00075  | Aarav Patel       |   35 | Female | Monthly          | 2026-03-20       | 2026-05-05    |             6 |             1 |         1 |
| CUST00108  | Sai Mehta         |   63 | Other  | Monthly          | 2025-02-04       | 2026-09-23    |             5 |             1 |         1 |
| CUST00157  | Dev Verma         |   28 | Male   | Monthly          | 2026-05-23       | 2026-06-03    |             7 |             1 |         1 |
| CUST00163  | Kabir Singh       |   28 | Male   | Monthly          | 2025-10-09       | 2026-08-26    |             7 |             1 |         1 |
| CUST00183  | Aditya Kumar      |   24 | Female | Yearly           | 2026-08-13       | 2026-09-21    |             9 |             1 |         1 |
| CUST00259  | Diya Agarwal      |   29 | Female | Monthly          | 2024-08-15       | 2026-08-13    |             6 |             1 |         1 |
| CUST00267  | Vikram Tiwari     |   37 | Female | Quarterly        | 2025-07-09       | 2026-05-18    |             3 |             1 |         1 |
| CUST00304  | Vivaan Tiwari     |   30 | Male   | Quarterly        | 2024-08-03       | 2026-06-05    |            10 |             1 |         1 |
| CUST00330  | Myra Kumar        |   29 | Male   | Quarterly        | 2024-03-27       | 2026-08-14    |            14 |             1 |         1 |
| CUST00347  | Noah Sen          |   23 | Female | Monthly          | 2026-04-15       | 2026-10-10    |             9 |             1 |         1 |
| CUST00354  | Diya Kapoor       |   49 | Female | Monthly          | 2025-03-01       | 2026-09-17    |             4 |             1 |         1 |
| CUST00360  | Krishna Das       |   49 | Female | Monthly          | 2026-02-02       | 2026-03-30    |             5 |             1 |         1 |
| CUST00394  | Nikhil Chopra     |   42 | Female | Quarterly        | 2024-05-20       | 2026-03-01    |             7 |             1 |         1 |
| CUST00396  | Sara Rao          |   45 | Male   | Monthly          | 2026-10-12       | 2026-10-23    |             5 |             1 |         1 |
| CUST00408  | Pooja Reddy       |   39 | Male   | Monthly          | 2025-05-23       | 2026-06-22    |             2 |             1 |         1 |
| CUST00409  | Sneha Mehta       |   26 | Female | Monthly          | 2025-08-02       | 2026-06-07    |             5 |             1 |         1 |
| CUST00413  | Rahul Menon       |   35 | Male   | Quarterly        | 2026-11-21       | 2026-11-21    |            10 |             1 |         1 |
| CUST00432  | Rahul Kumar       |   23 | Male   | Monthly          | 2026-03-07       | 2026-03-16    |             5 |             1 |         1 |
| CUST00491  | Karan Patel       |   27 | Male   | Monthly          | 2025-06-20       | 2026-01-18    |             7 |             1 |         1 |
| CUST00532  | Vikram Sen        |   34 | Female | Quarterly        | 2024-06-05       | 2026-09-25    |             8 |             1 |         1 |
| CUST00548  | Sophia Iyer       |   31 | Male   | Monthly          | 2025-07-06       | 2026-07-28    |             5 |             1 |         1 |
| CUST00563  | Vihaan Rao        |   20 | Female | Monthly          | 2025-06-18       | 2026-08-31    |             8 |             1 |         1 |
| CUST00576  | Diya Rao          |   35 | Female | Monthly          | 2025-03-28       | 2026-01-03    |             4 |             1 |         1 |
| CUST00579  | Kunal Saxena      |   18 | Female | Monthly          | 2026-10-10       | 2026-10-31    |             9 |             1 |         1 |
| CUST00588  | Vivaan Bansal     |   30 | Male   | Monthly          | 2026-11-21       | 2026-11-21    |             9 |             1 |         1 |
| CUST00643  | Priya Bansal      |   33 | Female | Monthly          | 2024-02-26       | 2026-07-23    |             8 |             1 |         1 |
| CUST00733  | Ayaan Sharma      |   35 | Female | Monthly          | 2026-06-05       | 2026-08-24    |             4 |             1 |         1 |
| CUST00764  | Divya Saxena      |   23 | Female | Quarterly        | 2026-11-04       | 2026-11-04    |             9 |             1 |         1 |
| CUST00915  | Sophia Desai      |   41 | Male   | Yearly           | 2025-09-20       | 2026-09-22    |             7 |             1 |         1 |
| CUST00947  | Ayaan Mishra      |   57 | Female | Monthly          | 2024-05-08       | 2026-04-01    |             8 |             1 |         1 |
| CUST00996  | Kavya Reddy       |   25 | Male   | Monthly          | 2026-05-26       | 2026-09-15    |             7 |             1 |         1 |
| CUST01236  | Liam Bose         |   59 | Female | Quarterly        | 2024-07-22       | 2026-06-09    |             9 |             1 |         1 |
| CUST01341  | Nikhil Gupta      |   19 | Male   | Quarterly        | 2026-02-18       | 2026-10-11    |             8 |             1 |         1 |
| CUST01370  | Vivaan Iyer       |   31 | Male   | Monthly          | 2025-02-24       | 2026-09-29    |             3 |             1 |         1 |
| CUST01375  | Emma Sen          |   36 | Male   | Monthly          | 2026-02-15       | 2026-07-05    |            10 |             1 |         1 |
| CUST01412  | Pari Menon        |   19 | Male   | Monthly          | 2025-04-12       | 2026-08-04    |             4 |             1 |         1 |
| CUST01416  | Noah Iyer         |   26 | Male   | Monthly          | 2026-05-27       | 2026-08-10    |             4 |             1 |         1 |
| CUST01473  | Divya Gupta       |   30 | Female | Monthly          | 2025-09-18       | 2026-10-29    |            10 |             1 |         1 |
| CUST01498  | Sara Mehta        |   35 | Male   | Monthly          | 2024-07-01       | 2026-03-03    |             3 |             1 |         1 |
| CUST01512  | Pooja Malhotra    |   27 | Male   | Quarterly        | 2025-11-10       | 2026-04-16    |             7 |             1 |         1 |
| CUST01517  | Neha Chatterjee   |   40 | Male   | Monthly          | 2025-12-26       | 2026-09-16    |             3 |             1 |         1 |
| CUST01717  | Ananya Bansal     |   35 | Female | Quarterly        | 2025-09-16       | 2026-09-17    |             6 |             1 |         1 |
| CUST01734  | Reyansh Menon     |   19 | Male   | Monthly          | 2024-01-30       | 2026-07-17    |             8 |             1 |         1 |
| CUST01752  | Zara Mehta        |   41 | Female | Monthly          | 2026-02-11       | 2026-07-07    |            12 |             1 |         1 |
| CUST01803  | Maya Pillai       |   44 | Female | Monthly          | 2025-04-08       | 2026-03-14    |             2 |             1 |         1 |
| CUST01824  | Emma Kapoor       |   57 | Female | Quarterly        | 2025-02-10       | 2026-09-23    |             3 |             1 |         1 |
| CUST01861  | Saanvi Rao        |   37 | Female | Monthly          | 2026-05-05       | 2026-10-02    |             8 |             1 |         1 |
| CUST01881  | Sophia Gupta      |   32 | Female | Monthly          | 2024-09-23       | 2026-09-26    |             5 |             1 |         1 |
| CUST02067  | Zara Saxena       |   38 | Female | Quarterly        | 2026-08-25       | 2026-09-19    |             6 |             1 |         1 |
| CUST02249  | Aadhya Patel      |   58 | Male   | Monthly          | 2026-08-13       | 2026-09-27    |             7 |             1 |         1 |
| CUST02314  | Liam Tiwari       |   27 | Female | Monthly          | 2026-02-21       | 2026-07-26    |             1 |             1 |         1 |
| CUST02337  | Ananya Malhotra   |   40 | Male   | Monthly          | 2024-09-27       | 2025-12-29    |             7 |             1 |         1 |
| CUST02497  | Divya Kumar       |   57 | Female | Quarterly        | 2026-06-04       | 2026-10-07    |             5 |             1 |         1 |
| CUST02506  | Myra Verma        |   31 | Male   | Monthly          | 2024-08-28       | 2026-08-20    |             2 |             1 |         1 |
| CUST02530  | Aarav Nair        |   61 | Male   | Quarterly        | 2025-10-31       | 2026-03-23    |             6 |             1 |         1 |
| CUST02589  | Sneha Malhotra    |   58 | Male   | Quarterly        | 2024-04-14       | 2026-06-30    |             7 |             1 |         1 |
| CUST02630  | Pari Reddy        |   34 | Male   | Quarterly        | 2025-09-07       | 2025-12-18    |             9 |             1 |         1 |
| CUST02701  | Sophia Pillai     |   30 | Male   | Quarterly        | 2024-09-20       | 2026-09-03    |             5 |             1 |         1 |
| CUST02760  | Myra Gupta        |   34 | Male   | Monthly          | 2024-05-04       | 2025-12-30    |             4 |             1 |         1 |
| CUST02834  | Nisha Bhat        |   20 | Male   | Yearly           | 2025-06-27       | 2025-12-26    |             6 |             1 |         1 |
| CUST02857  | Kavya Sen         |   39 | Female | Monthly          | 2026-11-08       | 2026-11-08    |             6 |             1 |         1 |
| CUST02900  | Karan Reddy       |   40 | Female | Monthly          | 2025-02-06       | 2026-02-20    |             9 |             1 |         1 |
| CUST02992  | Saanvi Reddy      |   28 | Female | Quarterly        | 2026-08-11       | 2026-08-15    |            12 |             1 |         1 |
| CUST03035  | Sai Chopra        |   28 | Female | Monthly          | 2024-01-31       | 2026-08-18    |             7 |             1 |         1 |
| CUST03061  | Kavya Gupta       |   39 | Female | Monthly          | 2024-12-16       | 2026-08-18    |             3 |             1 |         1 |
| CUST03154  | Noah Kapoor       |   25 | Male   | Monthly          | 2025-07-28       | 2026-05-26    |             7 |             1 |         1 |
| CUST03159  | Aditya Sen        |   30 | Male   | Monthly          | 2025-04-04       | 2026-09-24    |             8 |             1 |         1 |
| CUST03166  | Neha Das          |   53 | Female | Monthly          | 2026-11-10       | 2026-11-10    |             5 |             1 |         1 |
| CUST03216  | Aarav Pillai      |   53 | Female | Monthly          | 2025-07-02       | 2026-10-11    |            10 |             1 |         1 |
| CUST03232  | Sai Patel         |   39 | Male   | Monthly          | 2024-11-06       | 2026-03-20    |             7 |             1 |         1 |
| CUST03274  | Tanvi Kulkarni    |   35 | Male   | Quarterly        | 2026-06-02       | 2026-10-08    |            10 |             1 |         1 |
| CUST03296  | Tanvi Joshi       |   59 | Male   | Monthly          | 2026-03-08       | 2026-07-17    |            10 |             1 |         1 |
| CUST03506  | Neha Mehta        |   23 | Female | Quarterly        | 2026-10-11       | 2026-10-27    |             5 |             1 |         1 |
| CUST03570  | Noah Pandey       |   55 | Male   | Monthly          | 2026-06-25       | 2026-09-14    |             6 |             1 |         1 |
| CUST03634  | Kabir Gupta       |   19 | Female | Monthly          | 2025-02-14       | 2026-02-03    |             8 |             1 |         1 |
| CUST03678  | Harsh Pandey      |   22 | Male   | Quarterly        | 2024-05-02       | 2026-04-02    |             2 |             1 |         1 |
| CUST03687  | Harsh Sen         |   22 | Other  | Monthly          | 2025-11-12       | 2026-01-02    |             6 |             1 |         1 |
| CUST03728  | Sara Mishra       |   21 | Male   | Yearly           | 2025-08-25       | 2026-03-03    |             3 |             1 |         1 |
| CUST03759  | Riya Das          |   19 | Female | Monthly          | 2026-11-13       | 2026-11-13    |             3 |             1 |         1 |
| CUST03916  | Meera Pandey      |   38 | Male   | Monthly          | 2024-04-19       | 2026-03-16    |             6 |             1 |         1 |
| CUST03958  | Zara Kulkarni     |   57 | Male   | Monthly          | 2025-12-08       | 2026-08-03    |             5 |             1 |         1 |
| CUST04060  | Emma Verma        |   33 | Male   | Monthly          | 2025-04-20       | 2026-09-14    |             8 |             1 |         1 |
| CUST04081  | Reyansh Chopra    |   34 | Male   | Yearly           | 2024-04-14       | 2026-06-08    |             6 |             1 |         1 |
| CUST04130  | Vivaan Reddy      |   39 | Female | Monthly          | 2025-01-11       | 2026-03-15    |             4 |             1 |         1 |
| CUST04208  | Aadhya Chatterjee |   41 | Female | Monthly          | 2025-09-24       | 2026-07-01    |             5 |             1 |         1 |
| CUST04214  | Krishna Pillai    |   21 | Male   | Monthly          | 2025-11-06       | 2026-06-10    |             3 |             1 |         1 |
| CUST04220  | Maya Patel        |   20 | Male   | Quarterly        | 2025-01-13       | 2026-09-20    |             3 |             1 |         1 |
| CUST04230  | Nisha Agarwal     |   19 | Female | Monthly          | 2026-05-05       | 2026-09-25    |             7 |             1 |         1 |
| CUST04403  | Meera Reddy       |   25 | Female | Monthly          | 2025-03-01       | 2026-11-01    |             3 |             1 |         1 |
| CUST04447  | Rohan Chatterjee  |   40 | Female | Monthly          | 2024-07-06       | 2026-08-17    |             5 |             1 |         1 |
| CUST04492  | Rahul Agarwal     |   33 | Male   | Monthly          | 2024-09-02       | 2026-04-14    |             2 |             1 |         1 |
| CUST04535  | Priya Desai       |   28 | Male   | Monthly          | 2025-04-02       | 2026-04-24    |             6 |             1 |         1 |
| CUST04551  | Rohan Kumar       |   32 | Male   | Quarterly        | 2025-12-22       | 2026-01-03    |            12 |             1 |         1 |
| CUST04582  | Priya Bose        |   18 | Female | Monthly          | 2025-04-21       | 2026-01-06    |             7 |             1 |         1 |
| CUST04618  | Divya Reddy       |   52 | Male   | Monthly          | 2024-06-23       | 2026-06-28    |             6 |             1 |         1 |
| CUST04668  | Divya Verma       |   27 | Female | Monthly          | 2024-11-18       | 2026-05-17    |             4 |             1 |         1 |
| CUST04678  | Kunal Saxena      |   32 | Male   | Monthly          | 2025-05-21       | 2026-01-06    |             8 |             1 |         1 |
| CUST04685  | Meera Pandey      |   22 | Male   | Quarterly        | 2024-04-22       | 2026-09-14    |             7 |             1 |         1 |
| CUST04749  | Sneha Sen         |   35 | Male   | Monthly          | 2024-04-27       | 2026-04-16    |             8 |             1 |         1 |
| CUST04751  | Karan Malhotra    |   57 | Male   | Yearly           | 2025-11-10       | 2026-02-08    |             7 |             1 |         1 |
| CUST04825  | Tara Pillai       |   37 | Male   | Quarterly        | 2025-09-26       | 2026-06-10    |             7 |             1 |         1 |
| CUST04842  | Arjun Chopra      |   52 | Female | Monthly          | 2026-09-10       | 2026-09-29    |             7 |             1 |         1 |
| CUST04859  | Dev Nair          |   25 | Male   | Quarterly        | 2024-08-12       | 2026-10-16    |             8 |             1 |         1 |
| CUST04888  | Tara Bose         |   47 | Male   | Quarterly        | 2026-09-27       | 2026-10-26    |             2 |             1 |         1 |
| CUST00061  | Nikhil Patel      |   54 | Male   | Monthly          | 2026-03-14       | 2026-06-28    |             6 |             2 |         1 |
| CUST00066  | Reyansh Kapoor    |   45 | Male   | Yearly           | 2025-01-08       | 2026-03-02    |             5 |             2 |         1 |
| CUST00079  | Sneha Pillai      |   19 | Male   | Quarterly        | 2025-07-26       | 2026-03-15    |             4 |             2 |         1 |
| CUST00110  | Kunal Sharma      |   32 | Female | Monthly          | 2025-06-12       | 2026-03-01    |             5 |             2 |         1 |
| CUST00135  | Meera Iyer        |   51 | Female | Monthly          | 2026-01-22       | 2026-06-20    |             9 |             2 |         1 |
| CUST00139  | Sai Singh         |   23 | Female | Yearly           | 2025-11-10       | 2026-08-13    |             3 |             2 |         1 |
| CUST00164  | Aditya Bansal     |   21 | Female | Monthly          | 2024-11-28       | 2026-01-13    |             7 |             2 |         1 |
| CUST00232  | Neha Rao          |   30 | Male   | Monthly          | 2025-08-31       | 2026-06-09    |             6 |             2 |         1 |
| CUST00239  | Noah Iyer         |   52 | Female | Yearly           | 2024-03-11       | 2026-03-28    |             4 |             2 |         1 |
| CUST00272  | Pooja Nair        |   35 | Female | Quarterly        | 2026-01-13       | 2026-06-17    |             5 |             2 |         1 |
| CUST00273  | Zara Kumar        |   23 | Other  | Monthly          | 2025-11-22       | 2026-03-22    |            10 |             2 |         1 |
| CUST00278  | Rohan Gupta       |   21 | Female | Monthly          | 2024-02-20       | 2026-10-31    |             6 |             2 |         1 |
| CUST00284  | Meera Bansal      |   22 | Male   | Quarterly        | 2026-04-19       | 2026-09-06    |             3 |             2 |         1 |
| CUST00294  | Diya Das          |   24 | Female | Quarterly        | 2026-03-05       | 2026-07-23    |             6 |             2 |         1 |
| CUST00329  | Liam Saxena       |   23 | Female | Monthly          | 2025-10-25       | 2026-09-28    |            13 |             2 |         1 |
| CUST00338  | Reyansh Pandey    |   34 | Male   | Monthly          | 2024-04-19       | 2026-03-09    |            10 |             2 |         1 |
| CUST00346  | Harsh Kulkarni    |   32 | Female | Monthly          | 2026-07-12       | 2026-08-22    |             4 |             2 |         1 |
| CUST00436  | Rohan Singh       |   26 | Male   | Monthly          | 2025-11-01       | 2026-01-30    |             4 |             2 |         1 |
| CUST00456  | Aarav Menon       |   20 | Female | Monthly          | 2026-05-20       | 2026-10-25    |             8 |             2 |         1 |
| CUST00537  | Aditya Kapoor     |   18 | Female | Monthly          | 2026-08-12       | 2026-10-24    |             6 |             2 |         1 |
| CUST00556  | Krishna Pillai    |   26 | Male   | Monthly          | 2026-06-17       | 2026-10-14    |             7 |             2 |         1 |
| CUST00558  | Siddharth Mehta   |   59 | Female | Monthly          | 2026-02-26       | 2026-06-17    |             8 |             2 |         1 |
| CUST00673  | Isha Kapoor       |   26 | Female | Yearly           | 2024-02-04       | 2026-06-11    |             9 |             2 |         1 |
| CUST00690  | Sara Mishra       |   43 | Female | Quarterly        | 2026-01-05       | 2026-06-06    |            11 |             2 |         1 |
| CUST00716  | Isha Chopra       |   21 | Female | Quarterly        | 2026-07-24       | 2026-09-04    |             7 |             2 |         1 |
| CUST00754  | Riya Reddy        |   22 | Male   | Monthly          | 2024-11-23       | 2026-06-27    |            11 |             2 |         1 |
| CUST00805  | Rohan Malhotra    |   54 | Female | Monthly          | 2025-12-26       | 2026-06-11    |             7 |             2 |         1 |
| CUST00812  | Vikram Nair       |   20 | Male   | Monthly          | 2024-07-27       | 2026-09-15    |             5 |             2 |         1 |
| CUST00840  | Siddharth Agarwal |   32 | Female | Monthly          | 2026-02-22       | 2026-09-08    |             8 |             2 |         1 |
| CUST00852  | Sneha Agarwal     |   49 | Female | Monthly          | 2025-06-30       | 2026-10-25    |             3 |             2 |         1 |
| CUST00867  | Sophia Verma      |   51 | Male   | Yearly           | 2025-02-24       | 2026-07-12    |             3 |             2 |         1 |
| CUST00985  | Siddharth Verma   |   33 | Male   | Monthly          | 2026-05-01       | 2026-06-24    |             6 |             2 |         1 |
| CUST00999  | Diya Menon        |   38 | Male   | Monthly          | 2024-04-03       | 2026-01-28    |             7 |             2 |         1 |
| CUST01061  | Vivaan Chatterjee |   22 | Male   | Quarterly        | 2024-09-04       | 2026-08-16    |            11 |             2 |         1 |
| CUST01072  | Ayaan Malhotra    |   43 | Male   | Monthly          | 2024-09-23       | 2026-10-29    |             3 |             2 |         1 |
| CUST01137  | Dev Chopra        |   30 | Male   | Quarterly        | 2024-05-21       | 2026-03-29    |             9 |             2 |         1 |
| CUST01147  | Isha Agarwal      |   34 | Male   | Monthly          | 2026-09-30       | 2026-10-25    |             6 |             2 |         1 |
| CUST01181  | Olivia Nair       |   18 | Male   | Yearly           | 2024-10-05       | 2026-08-26    |             3 |             2 |         1 |
| CUST01233  | Pooja Verma       |   37 | Female | Quarterly        | 2026-02-08       | 2026-05-01    |             6 |             2 |         1 |
| CUST01247  | Neha Chopra       |   21 | Female | Monthly          | 2024-09-10       | 2026-09-04    |             6 |             2 |         1 |
| CUST01270  | Karan Bhat        |   21 | Female | Monthly          | 2025-05-05       | 2026-06-11    |             5 |             2 |         1 |
| CUST01298  | Sneha Bose        |   33 | Male   | Monthly          | 2025-05-29       | 2026-03-17    |             4 |             2 |         1 |
| CUST01311  | Saanvi Pillai     |   36 | Male   | Monthly          | 2025-07-22       | 2026-05-12    |             3 |             2 |         1 |
| CUST01331  | Nikhil Bhat       |   32 | Other  | Quarterly        | 2024-01-27       | 2026-01-23    |             8 |             2 |         1 |
| CUST01353  | Kunal Sharma      |   19 | Female | Yearly           | 2026-11-10       | 2026-11-10    |             8 |             2 |         1 |
| CUST01355  | Krishna Mehta     |   31 | Female | Quarterly        | 2025-11-02       | 2026-10-31    |             9 |             2 |         1 |
| CUST01377  | Saanvi Tiwari     |   19 | Other  | Monthly          | 2025-06-23       | 2026-04-23    |             6 |             2 |         1 |
| CUST01443  | Pari Reddy        |   32 | Female | Quarterly        | 2025-08-22       | 2026-10-03    |             8 |             2 |         1 |
| CUST01480  | Vivaan Saxena     |   40 | Male   | Monthly          | 2025-09-14       | 2026-10-31    |             3 |             2 |         1 |
| CUST01491  | Sophia Reddy      |   20 | Male   | Yearly           | 2026-04-10       | 2026-07-30    |             7 |             2 |         1 |
| CUST01501  | Amit Iyer         |   25 | Male   | Quarterly        | 2025-09-18       | 2026-01-06    |             8 |             2 |         1 |
| CUST01506  | Krishna Kapoor    |   31 | Female | Monthly          | 2026-01-17       | 2026-02-07    |             9 |             2 |         1 |
| CUST01529  | Siddharth Desai   |   24 | Female | Monthly          | 2025-02-27       | 2026-06-17    |             5 |             2 |         1 |
| CUST01538  | Ishaan Iyer       |   22 | Female | Yearly           | 2024-08-12       | 2026-10-07    |             6 |             2 |         1 |
| CUST01540  | Pooja Kumar       |   28 | Male   | Monthly          | 2026-06-12       | 2026-09-06    |             5 |             2 |         1 |
| CUST01544  | Pari Das          |   38 | Female | Monthly          | 2025-09-08       | 2026-02-11    |             6 |             2 |         1 |
| CUST01547  | Vihaan Desai      |   31 | Female | Monthly          | 2025-08-26       | 2026-06-03    |             5 |             2 |         1 |
| CUST01571  | Tanvi Saxena      |   33 | Male   | Monthly          | 2025-12-25       | 2026-08-25    |             6 |             2 |         1 |
| CUST01603  | Aarav Bhat        |   28 | Female | Quarterly        | 2026-04-11       | 2026-05-14    |             3 |             2 |         1 |
| CUST01617  | Diya Kumar        |   33 | Female | Quarterly        | 2026-04-28       | 2026-09-21    |             5 |             2 |         1 |
| CUST01641  | Vihaan Chatterjee |   19 | Male   | Quarterly        | 2024-03-13       | 2026-04-27    |             6 |             2 |         1 |
| CUST01647  | Vikram Chatterjee |   30 | Male   | Monthly          | 2024-09-15       | 2025-12-22    |             6 |             2 |         1 |
| CUST01703  | Anvi Menon        |   37 | Female | Monthly          | 2026-09-29       | 2026-10-02    |             9 |             2 |         1 |
| CUST01823  | Zara Bhat         |   31 | Female | Monthly          | 2025-05-05       | 2026-01-07    |             4 |             2 |         1 |
| CUST01827  | Aditya Bhat       |   22 | Male   | Quarterly        | 2024-08-10       | 2026-09-19    |             2 |             2 |         1 |
| CUST01833  | Nikhil Bansal     |   24 | Female | Monthly          | 2024-11-13       | 2026-06-09    |             4 |             2 |         1 |
| CUST01850  | Aarav Mehta       |   26 | Female | Monthly          | 2025-12-21       | 2026-10-31    |             5 |             2 |         1 |
| CUST01851  | Neha Patel        |   43 | Female | Monthly          | 2024-09-01       | 2026-03-03    |             7 |             2 |         1 |
| CUST01910  | Krishna Reddy     |   25 | Male   | Quarterly        | 2024-04-10       | 2026-01-29    |             5 |             2 |         1 |
| CUST01915  | Neha Rao          |   35 | Female | Monthly          | 2024-05-04       | 2026-07-18    |             1 |             2 |         1 |
| CUST01931  | Vivaan Chatterjee |   32 | Female | Monthly          | 2024-05-07       | 2026-07-23    |             7 |             2 |         1 |
| CUST01995  | Ishaan Desai      |   53 | Male   | Monthly          | 2026-01-29       | 2026-03-24    |             7 |             2 |         1 |
| CUST02033  | Kunal Chatterjee  |   35 | Male   | Monthly          | 2025-02-27       | 2026-01-12    |            10 |             2 |         1 |
| CUST02065  | Krishna Kumar     |   54 | Male   | Monthly          | 2024-07-08       | 2026-03-13    |            12 |             2 |         1 |
| CUST02078  | Dev Agarwal       |   40 | Male   | Quarterly        | 2026-05-27       | 2026-07-05    |             7 |             2 |         1 |
| CUST02102  | Ananya Gupta      |   43 | Other  | Monthly          | 2024-04-29       | 2026-03-24    |             4 |             2 |         1 |
| CUST02121  | Zara Rao          |   30 | Male   | Yearly           | 2026-12-01       | 2026-12-01    |             2 |             2 |         1 |
| CUST02123  | Sophia Patel      |   25 | Male   | Quarterly        | 2024-05-13       | 2026-01-06    |             8 |             2 |         1 |
| CUST02234  | Saanvi Nair       |   34 | Female | Monthly          | 2024-12-28       | 2026-07-07    |             4 |             2 |         1 |
| CUST02236  | Emma Malhotra     |   21 | Female | Monthly          | 2024-01-14       | 2026-08-16    |             6 |             2 |         1 |
| CUST02243  | Noah Kumar        |   56 | Female | Monthly          | 2026-09-23       | 2026-11-01    |             6 |             2 |         1 |
| CUST02251  | Reyansh Kapoor    |   23 | Male   | Monthly          | 2025-11-09       | 2026-02-20    |             4 |             2 |         1 |
| CUST02253  | Kunal Kulkarni    |   30 | Male   | Monthly          | 2024-09-07       | 2026-03-08    |             7 |             2 |         1 |
| CUST02277  | Saanvi Nair       |   23 | Male   | Monthly          | 2025-03-18       | 2026-02-20    |             5 |             2 |         1 |
| CUST02282  | Nikhil Bose       |   25 | Male   | Monthly          | 2024-12-30       | 2026-10-02    |             8 |             2 |         1 |
| CUST02294  | Diya Mishra       |   35 | Male   | Quarterly        | 2026-05-27       | 2026-10-29    |            10 |             2 |         1 |
| CUST02367  | Emma Iyer         |   21 | Male   | Monthly          | 2026-12-01       | 2026-12-01    |             7 |             2 |         1 |
| CUST02397  | Pooja Pandey      |   26 | Male   | Monthly          | 2026-06-03       | 2026-10-09    |             7 |             2 |         1 |
| CUST02428  | Liam Nair         |   46 | Female | Monthly          | 2026-01-24       | 2026-07-31    |             7 |             2 |         1 |
| CUST02537  | Karan Bansal      |   24 | Female | Monthly          | 2025-07-09       | 2026-03-15    |             8 |             2 |         1 |
| CUST02604  | Shruti Mishra     |   55 | Male   | Monthly          | 2024-10-20       | 2026-06-14    |             7 |             2 |         1 |
| CUST02629  | Pooja Rao         |   45 | Male   | Monthly          | 2025-04-18       | 2026-08-29    |             7 |             2 |         1 |
| CUST02651  | Ishaan Das        |   40 | Male   | Yearly           | 2025-02-15       | 2025-12-27    |             4 |             2 |         1 |
| CUST02676  | Vikram Malhotra   |   26 | Male   | Monthly          | 2025-12-20       | 2026-09-01    |             5 |             2 |         1 |
| CUST02714  | Arjun Joshi       |   18 | Male   | Monthly          | 2026-08-15       | 2026-10-11    |             8 |             2 |         1 |
| CUST02715  | Neha Kumar        |   23 | Male   | Monthly          | 2024-06-27       | 2026-08-13    |             4 |             2 |         1 |
| CUST02737  | Krishna Joshi     |   31 | Male   | Yearly           | 2024-02-05       | 2026-04-19    |             8 |             2 |         1 |
| CUST02738  | Pooja Malhotra    |   26 | Female | Monthly          | 2026-02-14       | 2026-06-09    |             4 |             2 |         1 |
| CUST02780  | Vivaan Kapoor     |   28 | Female | Monthly          | 2025-05-05       | 2026-06-14    |             7 |             2 |         1 |
| CUST02828  | Noah Tiwari       |   26 | Female | Quarterly        | 2026-02-12       | 2026-08-08    |             8 |             2 |         1 |
| CUST02842  | Tanvi Kumar       |   22 | Other  | Monthly          | 2026-07-14       | 2026-10-18    |             4 |             2 |         1 |
| CUST02846  | Nisha Tiwari      |   36 | Male   | Monthly          | 2025-03-11       | 2026-06-12    |             6 |             2 |         1 |
| CUST02911  | Rohan Bhat        |   41 | Male   | Monthly          | 2026-06-09       | 2026-09-10    |             7 |             2 |         1 |
| CUST02938  | Kavya Saxena      |   25 | Male   | Yearly           | 2024-08-21       | 2026-05-16    |             5 |             2 |         1 |
| CUST02960  | Krishna Patel     |   18 | Female | Quarterly        | 2024-08-10       | 2026-06-10    |             6 |             2 |         1 |
| CUST03003  | Maya Chatterjee   |   37 | Male   | Yearly           | 2025-07-21       | 2026-03-09    |             3 |             2 |         1 |
| CUST03048  | Meera Singh       |   18 | Other  | Yearly           | 2025-11-21       | 2025-12-28    |             7 |             2 |         1 |
| CUST03075  | Sneha Rao         |   28 | Male   | Monthly          | 2024-05-03       | 2026-01-27    |             5 |             2 |         1 |
| CUST03199  | Sophia Iyer       |   41 | Male   | Monthly          | 2025-05-11       | 2026-01-19    |            10 |             2 |         1 |
| CUST03250  | Saanvi Gupta      |   23 | Female | Yearly           | 2026-09-14       | 2026-10-18    |             4 |             2 |         1 |
| CUST03251  | Emma Pillai       |   22 | Female | Monthly          | 2025-07-15       | 2026-06-15    |             4 |             2 |         1 |
| CUST03259  | Kabir Bhat        |   29 | Male   | Monthly          | 2026-02-14       | 2026-09-04    |             6 |             2 |         1 |
| CUST03310  | Vikram Sharma     |   18 | Male   | Quarterly        | 2026-08-27       | 2026-09-25    |             5 |             2 |         1 |
| CUST03324  | Neha Saxena       |   30 | Male   | Monthly          | 2026-03-26       | 2026-10-22    |             3 |             2 |         1 |
| CUST03348  | Emma Malhotra     |   26 | Male   | Monthly          | 2025-07-07       | 2026-10-19    |             6 |             2 |         1 |
| CUST03366  | Amit Rao          |   27 | Female | Monthly          | 2026-12-01       | 2026-12-01    |            12 |             2 |         1 |
| CUST03368  | Nisha Pillai      |   39 | Male   | Monthly          | 2025-08-12       | 2026-09-16    |            10 |             2 |         1 |
| CUST03379  | Amit Bansal       |   20 | Female | Quarterly        | 2026-04-18       | 2026-08-01    |             3 |             2 |         1 |
| CUST03450  | Noah Rao          |   20 | Male   | Yearly           | 2025-11-16       | 2026-08-26    |             6 |             2 |         1 |
| CUST03460  | Krishna Bhat      |   27 | Male   | Monthly          | 2025-09-17       | 2026-02-05    |             2 |             2 |         1 |
| CUST03474  | Rohan Joshi       |   52 | Male   | Monthly          | 2026-12-01       | 2026-12-01    |             4 |             2 |         1 |
| CUST03492  | Rohan Mehta       |   18 | Female | Yearly           | 2026-08-16       | 2026-10-12    |             7 |             2 |         1 |
| CUST03537  | Varun Patel       |   21 | Male   | Quarterly        | 2024-04-15       | 2026-09-08    |             5 |             2 |         1 |
| CUST03541  | Sophia Bansal     |   19 | Male   | Monthly          | 2026-12-01       | 2026-12-01    |             7 |             2 |         1 |
| CUST03548  | Vikram Pandey     |   22 | Male   | Monthly          | 2026-08-16       | 2026-09-18    |             4 |             2 |         1 |
| CUST03569  | Divya Kumar       |   24 | Female | Monthly          | 2026-07-08       | 2026-08-05    |             5 |             2 |         1 |
| CUST03584  | Tanvi Kumar       |   21 | Male   | Quarterly        | 2024-07-24       | 2026-10-21    |             8 |             2 |         1 |
| CUST03646  | Sai Iyer          |   21 | Male   | Quarterly        | 2025-08-26       | 2026-06-28    |             9 |             2 |         1 |
| CUST03694  | Sai Bhat          |   25 | Male   | Quarterly        | 2026-02-15       | 2026-10-13    |             9 |             2 |         1 |
| CUST03697  | Riya Patel        |   44 | Male   | Monthly          | 2025-09-26       | 2025-12-24    |             6 |             2 |         1 |
| CUST03726  | Saanvi Malhotra   |   23 | Female | Monthly          | 2024-12-02       | 2026-03-25    |             8 |             2 |         1 |
| CUST03772  | Nikhil Pandey     |   59 | Male   | Quarterly        | 2024-04-27       | 2026-02-13    |             3 |             2 |         1 |
| CUST03783  | Saanvi Malhotra   |   27 | Female | Monthly          | 2025-04-04       | 2026-01-14    |             9 |             2 |         1 |
| CUST03806  | Vivaan Bose       |   24 | Male   | Monthly          | 2024-02-29       | 2026-06-28    |             8 |             2 |         1 |
| CUST03826  | Anvi Menon        |   22 | Other  | Monthly          | 2024-01-24       | 2026-04-16    |             8 |             2 |         1 |
| CUST03828  | Noah Chopra       |   32 | Male   | Monthly          | 2026-09-25       | 2026-11-02    |             5 |             2 |         1 |
| CUST03887  | Riya Saxena       |   33 | Male   | Quarterly        | 2025-06-06       | 2026-06-29    |             3 |             2 |         1 |
| CUST03905  | Saanvi Gupta      |   34 | Other  | Monthly          | 2025-08-28       | 2026-09-21    |             4 |             2 |         1 |
| CUST03923  | Ayaan Chopra      |   34 | Female | Monthly          | 2026-09-18       | 2026-10-31    |             8 |             2 |         1 |
| CUST03934  | Anvi Iyer         |   42 | Male   | Monthly          | 2026-10-03       | 2026-10-14    |             4 |             2 |         1 |
| CUST03938  | Varun Das         |   27 | Male   | Quarterly        | 2025-05-05       | 2026-08-07    |             7 |             2 |         1 |
| CUST03972  | Aadhya Mehta      |   19 | Male   | Monthly          | 2026-05-02       | 2026-09-19    |             7 |             2 |         1 |
| CUST04033  | Sneha Desai       |   40 | Female | Yearly           | 2026-11-12       | 2026-11-12    |             5 |             2 |         1 |
| CUST04035  | Zara Bhat         |   43 | Female | Monthly          | 2025-03-29       | 2026-01-29    |             8 |             2 |         1 |
| CUST04055  | Aadhya Pillai     |   25 | Male   | Quarterly        | 2025-02-06       | 2026-09-28    |             6 |             2 |         1 |
| CUST04070  | Anvi Pandey       |   31 | Male   | Quarterly        | 2026-11-08       | 2026-11-08    |             5 |             2 |         1 |
| CUST04093  | Sneha Kulkarni    |   59 | Male   | Monthly          | 2025-07-07       | 2026-06-11    |             5 |             2 |         1 |
| CUST04105  | Amit Sen          |   44 | Male   | Monthly          | 2025-05-11       | 2026-09-24    |             5 |             2 |         1 |
| CUST04106  | Nikhil Rao        |   53 | Male   | Monthly          | 2026-11-05       | 2026-11-05    |             7 |             2 |         1 |
| CUST04125  | Anvi Kapoor       |   39 | Male   | Monthly          | 2026-08-16       | 2026-09-11    |             4 |             2 |         1 |
| CUST04133  | Karan Pillai      |   27 | Male   | Monthly          | 2026-04-25       | 2026-05-05    |             6 |             2 |         1 |
| CUST04200  | Aditya Bansal     |   41 | Female | Quarterly        | 2024-02-23       | 2026-06-20    |             7 |             2 |         1 |
| CUST04206  | Sneha Bhat        |   26 | Female | Yearly           | 2024-07-10       | 2026-08-24    |             6 |             2 |         1 |
| CUST04212  | Shruti Mehta      |   21 | Female | Monthly          | 2024-12-11       | 2026-06-17    |             4 |             2 |         1 |
| CUST04237  | Arjun Malhotra    |   32 | Other  | Monthly          | 2025-05-23       | 2026-06-15    |             9 |             2 |         1 |
| CUST04256  | Myra Kumar        |   34 | Male   | Quarterly        | 2026-07-18       | 2026-10-28    |            11 |             2 |         1 |
| CUST04268  | Meera Iyer        |   33 | Female | Monthly          | 2025-02-02       | 2026-04-02    |             7 |             2 |         1 |
| CUST04297  | Harsh Chatterjee  |   23 | Female | Monthly          | 2024-09-05       | 2025-12-31    |             7 |             2 |         1 |
| CUST04311  | Siddharth Gupta   |   45 | Female | Monthly          | 2024-11-28       | 2026-04-23    |            10 |             2 |         1 |
| CUST04321  | Nisha Bhat        |   34 | Male   | Monthly          | 2024-08-07       | 2026-02-01    |             3 |             2 |         1 |
| CUST04373  | Anvi Saxena       |   48 | Female | Monthly          | 2025-04-05       | 2026-09-01    |             4 |             2 |         1 |
| CUST04419  | Rahul Chatterjee  |   18 | Female | Yearly           | 2026-02-08       | 2026-06-09    |             4 |             2 |         1 |
| CUST04423  | Dev Saxena        |   25 | Male   | Quarterly        | 2025-09-30       | 2026-10-30    |             6 |             2 |         1 |
| CUST04438  | Pari Mishra       |   22 | Male   | Monthly          | 2024-12-13       | 2026-05-22    |             7 |             2 |         1 |
| CUST04460  | Shruti Reddy      |   18 | Female | Monthly          | 2026-08-28       | 2026-09-23    |             4 |             2 |         1 |
| CUST04493  | Pooja Singh       |   38 | Female | Monthly          | 2024-10-04       | 2026-09-23    |             7 |             2 |         1 |
| CUST04522  | Zara Verma        |   28 | Female | Quarterly        | 2026-01-19       | 2026-06-17    |             5 |             2 |         1 |
| CUST04584  | Siddharth Bhat    |   37 | Male   | Yearly           | 2026-08-14       | 2026-09-29    |             4 |             2 |         1 |
| CUST04612  | Priya Kumar       |   37 | Male   | Monthly          | 2026-05-23       | 2026-08-26    |             2 |             2 |         1 |
| CUST04632  | Nikhil Kumar      |   28 | Male   | Monthly          | 2026-08-10       | 2026-09-24    |             5 |             2 |         1 |
| CUST04633  | Liam Verma        |   20 | Female | Monthly          | 2026-05-10       | 2026-08-04    |             9 |             2 |         1 |
| CUST04647  | Isha Menon        |   30 | Male   | Monthly          | 2026-11-18       | 2026-11-18    |             5 |             2 |         1 |
| CUST04650  | Arjun Sen         |   43 | Male   | Monthly          | 2025-12-05       | 2026-05-02    |             8 |             2 |         1 |
| CUST04725  | Meera Pandey      |   33 | Male   | Yearly           | 2026-07-12       | 2026-10-30    |             9 |             2 |         1 |
| CUST04738  | Emma Sen          |   32 | Female | Monthly          | 2026-09-11       | 2026-10-14    |             9 |             2 |         1 |
| CUST04748  | Rahul Iyer        |   49 | Female | Monthly          | 2024-02-07       | 2026-05-29    |             6 |             2 |         1 |
| CUST04760  | Krishna Rao       |   35 | Female | Yearly           | 2026-01-10       | 2026-09-17    |             8 |             2 |         1 |
| CUST04775  | Saanvi Sen        |   27 | Male   | Monthly          | 2026-10-16       | 2026-11-01    |             7 |             2 |         1 |
| CUST04833  | Reyansh Reddy     |   32 | Female | Monthly          | 2025-01-08       | 2026-01-28    |             6 |             2 |         1 |
| CUST04867  | Liam Chopra       |   41 | Male   | Monthly          | 2025-10-14       | 2026-08-17    |             6 |             2 |         1 |
| CUST04904  | Emma Verma        |   44 | Female | Monthly          | 2024-12-08       | 2026-08-02    |             9 |             2 |         1 |
| CUST04911  | Amit Patel        |   35 | Female | Quarterly        | 2024-08-25       | 2026-03-18    |             6 |             2 |         1 |
| CUST04912  | Sneha Bose        |   53 | Female | Monthly          | 2024-04-12       | 2026-08-20    |             7 |             2 |         1 |
| CUST04921  | Liam Bhat         |   33 | Male   | Monthly          | 2026-08-10       | 2026-08-13    |             7 |             2 |         1 |
| CUST04922  | Siddharth Bhat    |   18 | Male   | Yearly           | 2026-03-29       | 2026-05-29    |             7 |             2 |         1 |
| CUST04947  | Olivia Tiwari     |   29 | Female | Quarterly        | 2025-02-10       | 2026-01-25    |             5 |             2 |         1 |
+------------+-------------------+------+--------+------------------+------------------+---------------+---------------+---------------+-----------+

SELECT
    ->     Gender,
    ->     COUNT(*) AS Total_Customers
    -> FROM CustomerSubscriptions
    -> GROUP BY Gender;
+--------+-----------------+
| Gender | Total_Customers |
+--------+-----------------+
| Male   |            2441 |
| Female |            2364 |
| Other  |             195 |
+--------+-----------------+

SELECT
    ->     ROUND(AVG(Age), 2) AS Average_Age
    -> FROM CustomerSubscriptions;
+-------------+
| Average_Age |
+-------------+
|       34.85 |
+-------------+
SELECT
    ->     Gender,
    ->     COUNT(*) AS Total_Customers,
    ->     SUM(IsChurned) AS Churned_Customers,
    ->     ROUND(SUM(IsChurned) * 100.0 / COUNT(*), 2) AS Churn_Rate
    -> FROM CustomerSubscriptions
    -> GROUP BY Gender;
+--------+-----------------+-------------------+------------+
| Gender | Total_Customers | Churned_Customers | Churn_Rate |
+--------+-----------------+-------------------+------------+
| Male   |            2441 |               857 |      35.11 |
| Female |            2364 |               798 |      33.76 |
| Other  |             195 |                56 |      28.72 |
+--------+-----------------+-------------------+------------+
SELECT
    ->     CustomerID,
    ->     Name,
    ->     LastLoginDate,
    ->     DATEDIFF(CURDATE(), LastLoginDate) AS Days_Inactive,
    ->     IsChurned
    -> FROM CustomerSubscriptions
    -> WHERE DATEDIFF(CURDATE(), LastLoginDate) > 60
    -> ORDER BY Days_Inactive DESC;
+------------+----------------------+---------------+---------------+-----------+
| CustomerID | Name                 | LastLoginDate | Days_Inactive | IsChurned |
+------------+----------------------+---------------+---------------+-----------+
| CUST02630  | Pari Reddy           | 2025-12-18    |           365 |         1 |
| CUST00730  | Varun Pillai         | 2025-12-19    |           364 |         1 |
| CUST03984  | Vivaan Reddy         | 2025-12-19    |           364 |         1 |
| CUST00099  | Emma Bansal          | 2025-12-20    |           363 |         1 |
| CUST01216  | Arjun Rao            | 2025-12-20    |           363 |         1 |
| CUST01680  | Arjun Tiwari         | 2025-12-20    |           363 |         1 |
| CUST03833  | Karan Tiwari         | 2025-12-20    |           363 |         1 |
| CUST00438  | Myra Nair            | 2025-12-21    |           362 |         1 |
| CUST01744  | Ishaan Agarwal       | 2025-12-21    |           362 |         1 |
| CUST02792  | Sara Verma           | 2025-12-21    |           362 |         1 |
| CUST04740  | Pari Mishra          | 2025-12-21    |           362 |         1 |
| CUST01647  | Vikram Chatterjee    | 2025-12-22    |           361 |         1 |
| CUST03195  | Ananya Tiwari        | 2025-12-22    |           361 |         1 |
| CUST04320  | Priya Mehta          | 2025-12-22    |           361 |         1 |
| CUST03162  | Nikhil Bhat          | 2025-12-23    |           360 |         1 |
| CUST03332  | Liam Bose            | 2025-12-23    |           360 |         1 |
| CUST04600  | Pari Desai           | 2025-12-23    |           360 |         1 |
| CUST03614  | Emma Agarwal         | 2025-12-24    |           359 |         1 |
| CUST03697  | Riya Patel           | 2025-12-24    |           359 |         1 |
| CUST04588  | Diya Gupta           | 2025-12-24    |           359 |         1 |
| CUST04900  | Vihaan Pillai        | 2025-12-24    |           359 |         1 |
| CUST01541  | Siddharth Mehta      | 2025-12-25    |           358 |         1 |
| CUST01629  | Kunal Iyer           | 2025-12-25    |           358 |         1 |
| CUST02435  | Diya Sen             | 2025-12-25    |           358 |         1 |
| CUST01626  | Vihaan Bansal        | 2025-12-26    |           357 |         1 |
| CUST02834  | Nisha Bhat           | 2025-12-26    |           357 |         1 |
| CUST03618  | Sneha Reddy          | 2025-12-26    |           357 |         1 |
| CUST04120  | Shruti Agarwal       | 2025-12-26    |           357 |         1 |
| CUST02525  | Vihaan Chatterjee    | 2025-12-27    |           356 |         1 |
| CUST02651  | Ishaan Das           | 2025-12-27    |           356 |         1 |
| CUST02194  | Kavya Das            | 2025-12-28    |           355 |         1 |
| CUST03048  | Meera Singh          | 2025-12-28    |           355 |         1 |
| CUST02337  | Ananya Malhotra      | 2025-12-29    |           354 |         1 |
| CUST02442  | Noah Bansal          | 2025-12-29    |           354 |         1 |
| CUST03863  | Shruti Chatterjee    | 2025-12-29    |           354 |         1 |
| CUST04988  | Rahul Kapoor         | 2025-12-29    |           354 |         1 |
| CUST00184  | Varun Singh          | 2025-12-30    |           353 |         1 |
| CUST02760  | Myra Gupta           | 2025-12-30    |           353 |         1 |
| CUST02988  | Nisha Chatterjee     | 2025-12-30    |           353 |         1 |
| CUST04092  | Neha Pillai          | 2025-12-30    |           353 |         1 |
| CUST04811  | Anvi Mehta           | 2025-12-30    |           353 |         1 |
| CUST02136  | Amit Menon           | 2025-12-31    |           352 |         1 |
| CUST03655  | Nisha Mishra         | 2025-12-31    |           352 |         1 |
| CUST04297  | Harsh Chatterjee     | 2025-12-31    |           352 |         1 |
| CUST04343  | Ananya Bhat          | 2025-12-31    |           352 |         1 |
| CUST00897  | Vihaan Das           | 2026-01-01    |           351 |         1 |
| CUST02265  | Aditya Pandey        | 2026-01-01    |           351 |         1 |
| CUST00798  | Sophia Kumar         | 2026-01-02    |           350 |         1 |
| CUST01631  | Isha Gupta           | 2026-01-02    |           350 |         1 |
| CUST02572  | Ayaan Sen            | 2026-01-02    |           350 |         1 |
| CUST03421  | Priya Sharma         | 2026-01-02    |           350 |         1 |
| CUST03687  | Harsh Sen            | 2026-01-02    |           350 |         1 |
| CUST04552  | Sophia Sharma        | 2026-01-02    |           350 |         1 |
| CUST04597  | Tara Iyer            | 2026-01-02    |           350 |         1 |
| CUST00576  | Diya Rao             | 2026-01-03    |           349 |         1 |
| CUST00881  | Meera Saxena         | 2026-01-03    |           349 |         1 |
| CUST03253  | Olivia Rao           | 2026-01-03    |           349 |         1 |
| CUST04551  | Rohan Kumar          | 2026-01-03    |           349 |         1 |
| CUST04776  | Amit Chopra          | 2026-01-03    |           349 |         1 |
| CUST04232  | Tanvi Singh          | 2026-01-04    |           348 |         1 |
| CUST00073  | Isha Menon           | 2026-01-05    |           347 |         1 |
| CUST01398  | Divya Bansal         | 2026-01-05    |           347 |         1 |
| CUST03426  | Diya Kumar           | 2026-01-05    |           347 |         1 |
| CUST01322  | Vihaan Das           | 2026-01-06    |           346 |         1 |
| CUST01501  | Amit Iyer            | 2026-01-06    |           346 |         1 |
| CUST01513  | Meera Mehta          | 2026-01-06    |           346 |         1 |
| CUST01922  | Isha Agarwal         | 2026-01-06    |           346 |         1 |
| CUST02123  | Sophia Patel         | 2026-01-06    |           346 |         1 |
| CUST04582  | Priya Bose           | 2026-01-06    |           346 |         1 |
| CUST04678  | Kunal Saxena         | 2026-01-06    |           346 |         1 |
| CUST01823  | Zara Bhat            | 2026-01-07    |           345 |         1 |
| CUST02354  | Vikram Saxena        | 2026-01-07    |           345 |         1 |
| CUST00826  | Harsh Patel          | 2026-01-08    |           344 |         1 |
| CUST01471  | Amit Bansal          | 2026-01-08    |           344 |         1 |
| CUST00296  | Varun Sharma         | 2026-01-09    |           343 |         1 |
| CUST00701  | Tara Agarwal         | 2026-01-09    |           343 |         1 |
| CUST03503  | Zara Bhat            | 2026-01-09    |           343 |         1 |
| CUST03900  | Isha Chopra          | 2026-01-09    |           343 |         1 |
| CUST04280  | Tara Agarwal         | 2026-01-09    |           343 |         1 |
| CUST04284  | Kavya Chatterjee     | 2026-01-09    |           343 |         1 |
| CUST04471  | Ishaan Joshi         | 2026-01-09    |           343 |         1 |
| CUST00320  | Dev Patel            | 2026-01-10    |           342 |         1 |
| CUST04224  | Riya Verma           | 2026-01-10    |           342 |         1 |
| CUST00173  | Karan Tiwari         | 2026-01-11    |           341 |         1 |
| CUST01049  | Reyansh Patel        | 2026-01-11    |           341 |         1 |
| CUST01156  | Divya Kulkarni       | 2026-01-11    |           341 |         1 |
| CUST03749  | Tara Rao             | 2026-01-11    |           341 |         1 |
| CUST04501  | Varun Sharma         | 2026-01-11    |           341 |         1 |
| CUST01350  | Tanvi Gupta          | 2026-01-12    |           340 |         1 |
| CUST01716  | Sara Chatterjee      | 2026-01-12    |           340 |         1 |
| CUST02033  | Kunal Chatterjee     | 2026-01-12    |           340 |         1 |
| CUST00164  | Aditya Bansal        | 2026-01-13    |           339 |         1 |
| CUST01265  | Rohan Sen            | 2026-01-13    |           339 |         1 |
| CUST01888  | Krishna Sharma       | 2026-01-13    |           339 |         1 |
| CUST02822  | Neha Patel           | 2026-01-13    |           339 |         1 |
| CUST03657  | Rohan Bhat           | 2026-01-13    |           339 |         1 |
| CUST00517  | Sneha Pandey         | 2026-01-14    |           338 |         1 |
| CUST02187  | Riya Agarwal         | 2026-01-14    |           338 |         1 |
| CUST03783  | Saanvi Malhotra      | 2026-01-14    |           338 |         1 |
| CUST03868  | Neha Gupta           | 2026-01-14    |           338 |         1 |
| CUST02228  | Neha Sen             | 2026-01-15    |           337 |         1 |
| CUST01234  | Tara Iyer            | 2026-01-16    |           336 |         1 |
| CUST02364  | Ananya Kulkarni      | 2026-01-16    |           336 |         1 |
| CUST04304  | Maya Bose            | 2026-01-16    |           336 |         1 |
| CUST00555  | Nisha Chatterjee     | 2026-01-17    |           335 |         1 |
| CUST00491  | Karan Patel          | 2026-01-18    |           334 |         1 |
| CUST00670  | Pooja Sen            | 2026-01-18    |           334 |         1 |
| CUST02908  | Maya Verma           | 2026-01-18    |           334 |         1 |
| CUST03022  | Rohan Das            | 2026-01-18    |           334 |         1 |
| CUST03742  | Karan Bansal         | 2026-01-18    |           334 |         1 |
| CUST04570  | Nikhil Das           | 2026-01-18    |           334 |         1 |
| CUST00167  | Ananya Kumar         | 2026-01-19    |           333 |         1 |
| CUST03199  | Sophia Iyer          | 2026-01-19    |           333 |         1 |
| CUST03263  | Aarav Patel          | 2026-01-20    |           332 |         1 |
| CUST03536  | Amit Singh           | 2026-01-20    |           332 |         1 |
| CUST03732  | Tanvi Bansal         | 2026-01-20    |           332 |         1 |
| CUST04357  | Maya Das             | 2026-01-20    |           332 |         1 |
| CUST04800  | Aarav Agarwal        | 2026-01-20    |           332 |         1 |
| CUST02776  | Emma Chopra          | 2026-01-21    |           331 |         1 |
| CUST04337  | Kabir Nair           | 2026-01-21    |           331 |         1 |
| CUST00666  | Kabir Reddy          | 2026-01-22    |           330 |         1 |
| CUST01510  | Tara Sen             | 2026-01-22    |           330 |         1 |
| CUST01304  | Noah Chatterjee      | 2026-01-23    |           329 |         1 |
| CUST01331  | Nikhil Bhat          | 2026-01-23    |           329 |         1 |
| CUST01490  | Sara Nair            | 2026-01-23    |           329 |         1 |
| CUST02346  | Liam Malhotra        | 2026-01-23    |           329 |         1 |
| CUST03727  | Aadhya Pandey        | 2026-01-23    |           329 |         1 |
| CUST00134  | Priya Nair           | 2026-01-24    |           328 |         1 |
| CUST01837  | Neha Singh           | 2026-01-24    |           328 |         1 |
| CUST02570  | Priya Das            | 2026-01-24    |           328 |         1 |
| CUST00702  | Dev Gupta            | 2026-01-25    |           327 |         1 |
| CUST01816  | Arjun Patel          | 2026-01-25    |           327 |         1 |
| CUST04947  | Olivia Tiwari        | 2026-01-25    |           327 |         1 |
| CUST03054  | Ishaan Patel         | 2026-01-26    |           326 |         1 |
| CUST04817  | Aarav Rao            | 2026-01-26    |           326 |         1 |
| CUST00270  | Kunal Menon          | 2026-01-27    |           325 |         1 |
| CUST01103  | Zara Mishra          | 2026-01-27    |           325 |         1 |
| CUST01668  | Krishna Sen          | 2026-01-27    |           325 |         1 |
| CUST01842  | Nikhil Sharma        | 2026-01-27    |           325 |         1 |
| CUST02289  | Sneha Iyer           | 2026-01-27    |           325 |         1 |
| CUST02770  | Olivia Sen           | 2026-01-27    |           325 |         1 |
| CUST03075  | Sneha Rao            | 2026-01-27    |           325 |         1 |
| CUST04769  | Divya Pandey         | 2026-01-27    |           325 |         1 |
| CUST00999  | Diya Menon           | 2026-01-28    |           324 |         1 |
| CUST01483  | Rohan Joshi          | 2026-01-28    |           324 |         1 |
| CUST01775  | Riya Nair            | 2026-01-28    |           324 |         1 |
| CUST02126  | Sophia Kumar         | 2026-01-28    |           324 |         1 |
| CUST04833  | Reyansh Reddy        | 2026-01-28    |           324 |         1 |
| CUST00637  | Vivaan Joshi         | 2026-01-29    |           323 |         1 |
| CUST00829  | Emma Chopra          | 2026-01-29    |           323 |         1 |
| CUST01910  | Krishna Reddy        | 2026-01-29    |           323 |         1 |
| CUST02182  | Amit Gupta           | 2026-01-29    |           323 |         1 |
| CUST03103  | Sophia Desai         | 2026-01-29    |           323 |         1 |
| CUST04035  | Zara Bhat            | 2026-01-29    |           323 |         1 |
| CUST04828  | Diya Gupta           | 2026-01-29    |           323 |         1 |
| CUST04845  | Kunal Agarwal        | 2026-01-29    |           323 |         1 |
| CUST00436  | Rohan Singh          | 2026-01-30    |           322 |         1 |
| CUST01053  | Maya Rao             | 2026-01-30    |           322 |         1 |
| CUST03446  | Ishaan Pandey        | 2026-01-30    |           322 |         1 |
| CUST04461  | Kavya Bansal         | 2026-01-30    |           322 |         1 |
| CUST03320  | Neha Joshi           | 2026-01-31    |           321 |         1 |
| CUST04262  | Meera Joshi          | 2026-01-31    |           321 |         1 |
| CUST04518  | Reyansh Menon        | 2026-01-31    |           321 |         1 |
| CUST04609  | Reyansh Kulkarni     | 2026-01-31    |           321 |         1 |
| CUST04712  | Rahul Reddy          | 2026-01-31    |           321 |         1 |
| CUST01587  | Pari Bansal          | 2026-02-01    |           320 |         1 |
| CUST03403  | Emma Verma           | 2026-02-01    |           320 |         1 |
| CUST04026  | Sara Joshi           | 2026-02-01    |           320 |         1 |
| CUST04321  | Nisha Bhat           | 2026-02-01    |           320 |         1 |
| CUST04469  | Liam Kulkarni        | 2026-02-02    |           319 |         1 |
| CUST00872  | Harsh Rao            | 2026-02-03    |           318 |         1 |
| CUST02349  | Meera Rao            | 2026-02-03    |           318 |         1 |
| CUST02754  | Aarav Verma          | 2026-02-03    |           318 |         1 |
| CUST03432  | Priya Reddy          | 2026-02-03    |           318 |         1 |
| CUST03634  | Kabir Gupta          | 2026-02-03    |           318 |         1 |
| CUST04677  | Sara Iyer            | 2026-02-03    |           318 |         1 |
| CUST00064  | Harsh Sen            | 2026-02-04    |           317 |         1 |
| CUST00481  | Sai Agarwal          | 2026-02-04    |           317 |         1 |
| CUST00744  | Maya Malhotra        | 2026-02-04    |           317 |         1 |
| CUST01127  | Amit Menon           | 2026-02-04    |           317 |         1 |
| CUST03418  | Anvi Desai           | 2026-02-04    |           317 |         1 |
| CUST00603  | Vikram Pandey        | 2026-02-05    |           316 |         1 |
| CUST01406  | Krishna Sharma       | 2026-02-05    |           316 |         1 |
| CUST03141  | Kabir Mehta          | 2026-02-05    |           316 |         1 |
| CUST03460  | Krishna Bhat         | 2026-02-05    |           316 |         1 |
| CUST04951  | Kavya Mehta          | 2026-02-05    |           316 |         1 |
| CUST00152  | Neha Saxena          | 2026-02-07    |           314 |         1 |
| CUST00197  | Vihaan Patel         | 2026-02-07    |           314 |         1 |
| CUST01506  | Krishna Kapoor       | 2026-02-07    |           314 |         1 |
| CUST01599  | Zara Bose            | 2026-02-07    |           314 |         1 |
| CUST02145  | Nikhil Chopra        | 2026-02-07    |           314 |         1 |
| CUST04553  | Ishaan Rao           | 2026-02-07    |           314 |         1 |
| CUST02702  | Maya Pillai          | 2026-02-08    |           313 |         1 |
| CUST04185  | Maya Reddy           | 2026-02-08    |           313 |         1 |
| CUST04751  | Karan Malhotra       | 2026-02-08    |           313 |         1 |
| CUST04882  | Tara Desai           | 2026-02-08    |           313 |         1 |
| CUST00683  | Krishna Agarwal      | 2026-02-09    |           312 |         1 |
| CUST01342  | Rohan Das            | 2026-02-09    |           312 |         1 |
| CUST01439  | Karan Kulkarni       | 2026-02-09    |           312 |         1 |
| CUST02961  | Kavya Nair           | 2026-02-09    |           312 |         1 |
| CUST04413  | Noah Singh           | 2026-02-09    |           312 |         1 |
| CUST00879  | Vivaan Pillai        | 2026-02-10    |           311 |         1 |
| CUST01428  | Aadhya Bansal        | 2026-02-10    |           311 |         1 |
| CUST02997  | Neha Menon           | 2026-02-10    |           311 |         1 |
| CUST03407  | Vihaan Chopra        | 2026-02-10    |           311 |         1 |
| CUST01544  | Pari Das             | 2026-02-11    |           310 |         1 |
| CUST03067  | Shruti Sharma        | 2026-02-11    |           310 |         1 |
| CUST03365  | Shruti Pandey        | 2026-02-11    |           310 |         1 |
| CUST02166  | Saanvi Kulkarni      | 2026-02-12    |           309 |         1 |
| CUST03238  | Nikhil Pandey        | 2026-02-12    |           309 |         1 |
| CUST03632  | Harsh Singh          | 2026-02-12    |           309 |         1 |
| CUST01040  | Diya Das             | 2026-02-13    |           308 |         1 |
| CUST01052  | Aditya Bansal        | 2026-02-13    |           308 |         1 |
| CUST01570  | Rohan Patel          | 2026-02-13    |           308 |         1 |
| CUST01777  | Diya Joshi           | 2026-02-13    |           308 |         1 |
| CUST01911  | Nikhil Kumar         | 2026-02-13    |           308 |         1 |
| CUST02430  | Vikram Verma         | 2026-02-13    |           308 |         1 |
| CUST03772  | Nikhil Pandey        | 2026-02-13    |           308 |         1 |
| CUST02396  | Shruti Nair          | 2026-02-14    |           307 |         1 |
| CUST02837  | Anvi Kumar           | 2026-02-14    |           307 |         1 |
| CUST04231  | Isha Gupta           | 2026-02-14    |           307 |         1 |
| CUST04495  | Kavya Iyer           | 2026-02-14    |           307 |         1 |
| CUST01364  | Ayaan Das            | 2026-02-15    |           306 |         1 |
| CUST00746  | Kunal Menon          | 2026-02-16    |           305 |         1 |
| CUST01657  | Dev Mishra           | 2026-02-16    |           305 |         1 |
| CUST02058  | Pari Agarwal         | 2026-02-16    |           305 |         1 |
| CUST02561  | Vivaan Saxena        | 2026-02-16    |           305 |         1 |
| CUST00292  | Pooja Mishra         | 2026-02-17    |           304 |         1 |
| CUST02929  | Vikram Menon         | 2026-02-17    |           304 |         1 |
| CUST00230  | Anvi Desai           | 2026-02-18    |           303 |         1 |
| CUST00313  | Tara Kulkarni        | 2026-02-18    |           303 |         1 |
| CUST03825  | Riya Bose            | 2026-02-18    |           303 |         1 |
| CUST04298  | Varun Mishra         | 2026-02-18    |           303 |         1 |
| CUST00887  | Emma Bose            | 2026-02-19    |           302 |         1 |
| CUST04213  | Vivaan Joshi         | 2026-02-19    |           302 |         1 |
| CUST04574  | Kavya Bose           | 2026-02-19    |           302 |         1 |
| CUST02251  | Reyansh Kapoor       | 2026-02-20    |           301 |         1 |
| CUST02277  | Saanvi Nair          | 2026-02-20    |           301 |         1 |
| CUST02900  | Karan Reddy          | 2026-02-20    |           301 |         1 |
| CUST04707  | Divya Sen            | 2026-02-20    |           301 |         1 |
| CUST01139  | Shruti Sen           | 2026-02-21    |           300 |         1 |
| CUST02815  | Myra Patel           | 2026-02-21    |           300 |         1 |
| CUST02534  | Nikhil Chopra        | 2026-02-22    |           299 |         1 |
| CUST04909  | Aditya Saxena        | 2026-02-22    |           299 |         1 |
| CUST00143  | Sneha Patel          | 2026-02-23    |           298 |         1 |
| CUST01081  | Tanvi Das            | 2026-02-23    |           298 |         1 |
| CUST01455  | Meera Joshi          | 2026-02-23    |           298 |         1 |
| CUST02270  | Rohan Pandey         | 2026-02-23    |           298 |         1 |
| CUST03095  | Nisha Sharma         | 2026-02-23    |           298 |         1 |
| CUST03134  | Tanvi Kumar          | 2026-02-23    |           298 |         1 |
| CUST00025  | Krishna Gupta        | 2026-02-24    |           297 |         1 |
| CUST00156  | Kabir Bose           | 2026-02-24    |           297 |         1 |
| CUST01442  | Vihaan Bose          | 2026-02-24    |           297 |         1 |
| CUST02137  | Olivia Patel         | 2026-02-24    |           297 |         1 |
| CUST00124  | Neha Nair            | 2026-02-25    |           296 |         1 |
| CUST00769  | Ishaan Saxena        | 2026-02-25    |           296 |         1 |
| CUST04100  | Arjun Tiwari         | 2026-02-25    |           296 |         1 |
| CUST00404  | Ayaan Iyer           | 2026-02-26    |           295 |         1 |
| CUST01404  | Rohan Verma          | 2026-02-26    |           295 |         1 |
| CUST01436  | Maya Tiwari          | 2026-02-26    |           295 |         1 |
| CUST03020  | Isha Bansal          | 2026-02-26    |           295 |         1 |
| CUST03105  | Rahul Saxena         | 2026-02-26    |           295 |         1 |
| CUST00792  | Rohan Mishra         | 2026-02-28    |           293 |         1 |
| CUST01066  | Sara Desai           | 2026-02-28    |           293 |         1 |
| CUST01640  | Kunal Singh          | 2026-02-28    |           293 |         1 |
| CUST03552  | Ayaan Bansal         | 2026-02-28    |           293 |         1 |
| CUST04411  | Sophia Das           | 2026-02-28    |           293 |         1 |
| CUST04926  | Arjun Sen            | 2026-02-28    |           293 |         1 |
| CUST00110  | Kunal Sharma         | 2026-03-01    |           292 |         1 |
| CUST00394  | Nikhil Chopra        | 2026-03-01    |           292 |         1 |
| CUST01962  | Liam Gupta           | 2026-03-01    |           292 |         1 |
| CUST02085  | Nikhil Kulkarni      | 2026-03-01    |           292 |         1 |
| CUST00066  | Reyansh Kapoor       | 2026-03-02    |           291 |         1 |
| CUST02278  | Divya Chatterjee     | 2026-03-02    |           291 |         1 |
| CUST04140  | Sophia Chatterjee    | 2026-03-02    |           291 |         1 |
| CUST04340  | Amit Patel           | 2026-03-02    |           291 |         1 |
| CUST04429  | Vivaan Kumar         | 2026-03-02    |           291 |         1 |
| CUST01344  | Harsh Kapoor         | 2026-03-03    |           290 |         1 |
| CUST01498  | Sara Mehta           | 2026-03-03    |           290 |         1 |
| CUST01851  | Neha Patel           | 2026-03-03    |           290 |         1 |
| CUST01859  | Harsh Kapoor         | 2026-03-03    |           290 |         1 |
| CUST03351  | Diya Pandey          | 2026-03-03    |           290 |         1 |
| CUST03728  | Sara Mishra          | 2026-03-03    |           290 |         1 |
| CUST01430  | Karan Verma          | 2026-03-04    |           289 |         1 |
| CUST01534  | Olivia Sen           | 2026-03-05    |           288 |         1 |
| CUST01628  | Nikhil Sen           | 2026-03-05    |           288 |         1 |
| CUST02585  | Nikhil Singh         | 2026-03-05    |           288 |         1 |
| CUST03139  | Pooja Sharma         | 2026-03-05    |           288 |         1 |
| CUST03688  | Pari Gupta           | 2026-03-05    |           288 |         1 |
| CUST03750  | Ananya Chopra        | 2026-03-06    |           287 |         1 |
| CUST00383  | Aarav Patel          | 2026-03-07    |           286 |         1 |
| CUST02512  | Dev Bhat             | 2026-03-07    |           286 |         1 |
| CUST02907  | Priya Malhotra       | 2026-03-07    |           286 |         1 |
| CUST00559  | Kunal Reddy          | 2026-03-08    |           285 |         1 |
| CUST00664  | Olivia Bhat          | 2026-03-08    |           285 |         1 |
| CUST02253  | Kunal Kulkarni       | 2026-03-08    |           285 |         1 |
| CUST03192  | Isha Das             | 2026-03-08    |           285 |         1 |
| CUST04906  | Arjun Kulkarni       | 2026-03-08    |           285 |         1 |
| CUST00096  | Sophia Saxena        | 2026-03-09    |           284 |         1 |
| CUST00321  | Kabir Reddy          | 2026-03-09    |           284 |         1 |
| CUST00338  | Reyansh Pandey       | 2026-03-09    |           284 |         1 |
| CUST02999  | Ananya Pandey        | 2026-03-09    |           284 |         1 |
| CUST03003  | Maya Chatterjee      | 2026-03-09    |           284 |         1 |
| CUST03311  | Kavya Menon          | 2026-03-09    |           284 |         1 |
| CUST03470  | Amit Rao             | 2026-03-09    |           284 |         1 |
| CUST04893  | Tara Saxena          | 2026-03-10    |           283 |         1 |
| CUST02845  | Divya Patel          | 2026-03-11    |           282 |         1 |
| CUST03164  | Emma Sen             | 2026-03-11    |           282 |         1 |
| CUST03171  | Karan Verma          | 2026-03-11    |           282 |         1 |
| CUST03448  | Varun Kulkarni       | 2026-03-11    |           282 |         1 |
| CUST04935  | Priya Agarwal        | 2026-03-11    |           282 |         1 |
| CUST01159  | Harsh Bose           | 2026-03-12    |           281 |         1 |
| CUST03461  | Sneha Kapoor         | 2026-03-12    |           281 |         1 |
| CUST03639  | Diya Saxena          | 2026-03-12    |           281 |         1 |
| CUST03993  | Arjun Joshi          | 2026-03-12    |           281 |         1 |
| CUST02065  | Krishna Kumar        | 2026-03-13    |           280 |         1 |
| CUST04376  | Noah Bose            | 2026-03-13    |           280 |         1 |
| CUST01803  | Maya Pillai          | 2026-03-14    |           279 |         1 |
| CUST04089  | Sai Chopra           | 2026-03-14    |           279 |         1 |
| CUST04257  | Aditya Saxena        | 2026-03-14    |           279 |         1 |
| CUST04666  | Neha Mishra          | 2026-03-14    |           279 |         1 |
| CUST00079  | Sneha Pillai         | 2026-03-15    |           278 |         1 |
| CUST00422  | Karan Verma          | 2026-03-15    |           278 |         1 |
| CUST00943  | Isha Bose            | 2026-03-15    |           278 |         1 |
| CUST02339  | Zara Bansal          | 2026-03-15    |           278 |         1 |
| CUST02537  | Karan Bansal         | 2026-03-15    |           278 |         1 |
| CUST03065  | Dev Bansal           | 2026-03-15    |           278 |         1 |
| CUST04130  | Vivaan Reddy         | 2026-03-15    |           278 |         1 |
| CUST04359  | Reyansh Mehta        | 2026-03-15    |           278 |         1 |
| CUST04374  | Vihaan Mehta         | 2026-03-15    |           278 |         1 |
| CUST00290  | Priya Singh          | 2026-03-16    |           277 |         1 |
| CUST00432  | Rahul Kumar          | 2026-03-16    |           277 |         1 |
| CUST00515  | Pari Rao             | 2026-03-16    |           277 |         1 |
| CUST00661  | Sara Bose            | 2026-03-16    |           277 |         1 |
| CUST01468  | Vihaan Gupta         | 2026-03-16    |           277 |         1 |
| CUST01891  | Nikhil Kapoor        | 2026-03-16    |           277 |         1 |
| CUST03309  | Sai Patel            | 2026-03-16    |           277 |         1 |
| CUST03916  | Meera Pandey         | 2026-03-16    |           277 |         1 |
| CUST01298  | Sneha Bose           | 2026-03-17    |           276 |         1 |
| CUST02769  | Amit Agarwal         | 2026-03-17    |           276 |         1 |
| CUST04876  | Arjun Kulkarni       | 2026-03-17    |           276 |         1 |
| CUST01597  | Amit Saxena          | 2026-03-18    |           275 |         1 |
| CUST02181  | Rahul Menon          | 2026-03-18    |           275 |         1 |
| CUST04911  | Amit Patel           | 2026-03-18    |           275 |         1 |
| CUST04724  | Krishna Verma        | 2026-03-19    |           274 |         1 |
| CUST00486  | Neha Pillai          | 2026-03-20    |           273 |         1 |
| CUST00523  | Zara Pillai          | 2026-03-20    |           273 |         1 |
| CUST03232  | Sai Patel            | 2026-03-20    |           273 |         1 |
| CUST04180  | Dev Pillai           | 2026-03-20    |           273 |         1 |
| CUST04557  | Kabir Desai          | 2026-03-20    |           273 |         1 |
| CUST04894  | Noah Iyer            | 2026-03-20    |           273 |         1 |
| CUST03695  | Zara Iyer            | 2026-03-21    |           272 |         1 |
| CUST04790  | Aditya Iyer          | 2026-03-21    |           272 |         1 |
| CUST00243  | Ayaan Agarwal        | 2026-03-22    |           271 |         1 |
| CUST00273  | Zara Kumar           | 2026-03-22    |           271 |         1 |
| CUST00806  | Isha Malhotra        | 2026-03-22    |           271 |         1 |
| CUST01613  | Liam Singh           | 2026-03-22    |           271 |         1 |
| CUST02158  | Vivaan Mehta         | 2026-03-22    |           271 |         1 |
| CUST02744  | Ayaan Malhotra       | 2026-03-22    |           271 |         1 |
| CUST04381  | Diya Nair            | 2026-03-22    |           271 |         1 |
| CUST02530  | Aarav Nair           | 2026-03-23    |           270 |         1 |
| CUST02727  | Vivaan Nair          | 2026-03-23    |           270 |         1 |
| CUST04896  | Sara Sen             | 2026-03-23    |           270 |         1 |
| CUST04927  | Noah Bhat            | 2026-03-23    |           270 |         1 |
| CUST00851  | Myra Pillai          | 2026-03-24    |           269 |         1 |
| CUST01995  | Ishaan Desai         | 2026-03-24    |           269 |         1 |
| CUST01996  | Sara Chopra          | 2026-03-24    |           269 |         1 |
| CUST02102  | Ananya Gupta         | 2026-03-24    |           269 |         1 |
| CUST02771  | Anvi Bose            | 2026-03-24    |           269 |         1 |
| CUST03104  | Ayaan Mehta          | 2026-03-24    |           269 |         1 |
| CUST03353  | Harsh Menon          | 2026-03-24    |           269 |         1 |
| CUST03848  | Nikhil Bose          | 2026-03-24    |           269 |         1 |
| CUST04917  | Saanvi Gupta         | 2026-03-24    |           269 |         1 |
| CUST00305  | Tara Patel           | 2026-03-25    |           268 |         1 |
| CUST01532  | Reyansh Chopra       | 2026-03-25    |           268 |         1 |
| CUST01681  | Kunal Bansal         | 2026-03-25    |           268 |         1 |
| CUST03726  | Saanvi Malhotra      | 2026-03-25    |           268 |         1 |
| CUST02263  | Ayaan Gupta          | 2026-03-26    |           267 |         1 |
| CUST03733  | Pooja Sharma         | 2026-03-26    |           267 |         1 |
| CUST04241  | Pari Patel           | 2026-03-26    |           267 |         1 |
| CUST04534  | Vihaan Chopra        | 2026-03-26    |           267 |         1 |
| CUST00303  | Diya Desai           | 2026-03-27    |           266 |         1 |
| CUST01068  | Tanvi Malhotra       | 2026-03-27    |           266 |         1 |
| CUST01835  | Zara Das             | 2026-03-27    |           266 |         1 |
| CUST00026  | Sara Reddy           | 2026-03-28    |           265 |         1 |
| CUST00239  | Noah Iyer            | 2026-03-28    |           265 |         1 |
| CUST04115  | Aadhya Bansal        | 2026-03-28    |           265 |         1 |
| CUST04143  | Priya Nair           | 2026-03-28    |           265 |         1 |
| CUST00605  | Ananya Kapoor        | 2026-03-29    |           264 |         1 |
| CUST01137  | Dev Chopra           | 2026-03-29    |           264 |         1 |
| CUST01386  | Sophia Pillai        | 2026-03-29    |           264 |         1 |
| CUST02847  | Aarav Saxena         | 2026-03-29    |           264 |         1 |
| CUST00360  | Krishna Das          | 2026-03-30    |           263 |         1 |
| CUST00516  | Vikram Desai         | 2026-03-30    |           263 |         1 |
| CUST00339  | Aadhya Bansal        | 2026-03-31    |           262 |         1 |
| CUST00527  | Divya Patel          | 2026-03-31    |           262 |         1 |
| CUST00577  | Aarav Sen            | 2026-03-31    |           262 |         1 |
| CUST00694  | Priya Bose           | 2026-03-31    |           262 |         1 |
| CUST01633  | Divya Desai          | 2026-03-31    |           262 |         1 |
| CUST02947  | Ayaan Bhat           | 2026-03-31    |           262 |         1 |
| CUST03502  | Liam Menon           | 2026-03-31    |           262 |         1 |
| CUST00947  | Ayaan Mishra         | 2026-04-01    |           261 |         1 |
| CUST02668  | Rohan Verma          | 2026-04-01    |           261 |         1 |
| CUST03109  | Ananya Gupta         | 2026-04-01    |           261 |         1 |
| CUST00551  | Vikram Agarwal       | 2026-04-02    |           260 |         1 |
| CUST01126  | Nikhil Tiwari        | 2026-04-02    |           260 |         1 |
| CUST01149  | Nikhil Sen           | 2026-04-02    |           260 |         1 |
| CUST01838  | Vikram Kumar         | 2026-04-02    |           260 |         1 |
| CUST03678  | Harsh Pandey         | 2026-04-02    |           260 |         1 |
| CUST04268  | Meera Iyer           | 2026-04-02    |           260 |         1 |
| CUST00467  | Sara Saxena          | 2026-04-03    |           259 |         1 |
| CUST00984  | Myra Mehta           | 2026-04-03    |           259 |         1 |
| CUST03666  | Divya Nair           | 2026-04-03    |           259 |         1 |
| CUST03906  | Rahul Joshi          | 2026-04-03    |           259 |         1 |
| CUST04874  | Noah Joshi           | 2026-04-03    |           259 |         1 |
| CUST01944  | Isha Desai           | 2026-04-04    |           258 |         1 |
| CUST00483  | Olivia Malhotra      | 2026-04-05    |           257 |         1 |
| CUST02705  | Noah Kumar           | 2026-04-05    |           257 |         1 |
| CUST03591  | Sneha Bose           | 2026-04-05    |           257 |         1 |
| CUST04976  | Olivia Das           | 2026-04-06    |           256 |         1 |
| CUST00003  | Olivia Mehta         | 2026-04-07    |           255 |         1 |
| CUST00118  | Harsh Verma          | 2026-04-07    |           255 |         1 |
| CUST00205  | Dev Desai            | 2026-04-07    |           255 |         1 |
| CUST02855  | Vihaan Pillai        | 2026-04-07    |           255 |         1 |
| CUST04872  | Diya Patel           | 2026-04-07    |           255 |         1 |
| CUST04529  | Vihaan Iyer          | 2026-04-08    |           254 |         1 |
| CUST04919  | Neha Kapoor          | 2026-04-08    |           254 |         1 |
| CUST00077  | Aadhya Patel         | 2026-04-09    |           253 |         1 |
| CUST01834  | Meera Kapoor         | 2026-04-09    |           253 |         1 |
| CUST03059  | Siddharth Saxena     | 2026-04-09    |           253 |         1 |
| CUST03613  | Varun Sharma         | 2026-04-09    |           253 |         1 |
| CUST03769  | Neha Pandey          | 2026-04-09    |           253 |         1 |
| CUST04123  | Zara Joshi           | 2026-04-09    |           253 |         1 |
| CUST04770  | Kabir Iyer           | 2026-04-09    |           253 |         1 |
| CUST02076  | Aditya Joshi         | 2026-04-10    |           252 |         1 |
| CUST02272  | Saanvi Bose          | 2026-04-10    |           252 |         1 |
| CUST03165  | Zara Verma           | 2026-04-10    |           252 |         1 |
| CUST00795  | Meera Bhat           | 2026-04-11    |           251 |         1 |
| CUST01846  | Isha Chatterjee      | 2026-04-11    |           251 |         1 |
| CUST02296  | Zara Saxena          | 2026-04-12    |           250 |         1 |
| CUST02544  | Aditya Das           | 2026-04-12    |           250 |         1 |
| CUST00251  | Anvi Kulkarni        | 2026-04-13    |           249 |         1 |
| CUST00993  | Pari Saxena          | 2026-04-13    |           249 |         1 |
| CUST02312  | Vihaan Mehta         | 2026-04-13    |           249 |         1 |
| CUST02844  | Zara Patel           | 2026-04-13    |           249 |         1 |
| CUST00332  | Karan Menon          | 2026-04-14    |           248 |         1 |
| CUST01346  | Harsh Chatterjee     | 2026-04-14    |           248 |         1 |
| CUST02258  | Vikram Sharma        | 2026-04-14    |           248 |         1 |
| CUST04492  | Rahul Agarwal        | 2026-04-14    |           248 |         1 |
| CUST00048  | Anvi Kulkarni        | 2026-04-15    |           247 |         1 |
| CUST01457  | Ananya Das           | 2026-04-15    |           247 |         1 |
| CUST03153  | Priya Saxena         | 2026-04-15    |           247 |         1 |
| CUST04336  | Ayaan Das            | 2026-04-15    |           247 |         1 |
| CUST01512  | Pooja Malhotra       | 2026-04-16    |           246 |         1 |
| CUST01771  | Nikhil Iyer          | 2026-04-16    |           246 |         1 |
| CUST02722  | Saanvi Desai         | 2026-04-16    |           246 |         1 |
| CUST03101  | Tanvi Rao            | 2026-04-16    |           246 |         1 |
| CUST03231  | Aadhya Kulkarni      | 2026-04-16    |           246 |         1 |
| CUST03826  | Anvi Menon           | 2026-04-16    |           246 |         1 |
| CUST04142  | Varun Kumar          | 2026-04-16    |           246 |         1 |
| CUST04749  | Sneha Sen            | 2026-04-16    |           246 |         1 |
| CUST01083  | Varun Sharma         | 2026-04-17    |           245 |         1 |
| CUST01235  | Krishna Sharma       | 2026-04-17    |           245 |         1 |
| CUST01362  | Rahul Agarwal        | 2026-04-17    |           245 |         1 |
| CUST03249  | Aadhya Desai         | 2026-04-17    |           245 |         1 |
| CUST04829  | Dev Sen              | 2026-04-17    |           245 |         1 |
| CUST02240  | Rohan Bansal         | 2026-04-18    |           244 |         1 |
| CUST02639  | Harsh Kumar          | 2026-04-18    |           244 |         1 |
| CUST02978  | Divya Chatterjee     | 2026-04-18    |           244 |         1 |
| CUST03211  | Harsh Sen            | 2026-04-18    |           244 |         1 |
| CUST00849  | Zara Joshi           | 2026-04-19    |           243 |         1 |
| CUST01561  | Krishna Bose         | 2026-04-19    |           243 |         1 |
| CUST02737  | Krishna Joshi        | 2026-04-19    |           243 |         1 |
| CUST03649  | Riya Nair            | 2026-04-19    |           243 |         1 |
| CUST04448  | Vihaan Bhat          | 2026-04-19    |           243 |         1 |
| CUST04956  | Rahul Mehta          | 2026-04-19    |           243 |         1 |
| CUST00262  | Meera Saxena         | 2026-04-20    |           242 |         1 |
| CUST02593  | Rahul Kapoor         | 2026-04-20    |           242 |         1 |
| CUST04192  | Sai Singh            | 2026-04-20    |           242 |         1 |
| CUST00445  | Aadhya Kapoor        | 2026-04-21    |           241 |         1 |
| CUST00777  | Krishna Menon        | 2026-04-21    |           241 |         1 |
| CUST02891  | Divya Desai          | 2026-04-21    |           241 |         1 |
| CUST03181  | Karan Agarwal        | 2026-04-21    |           241 |         1 |
| CUST04636  | Pooja Malhotra       | 2026-04-21    |           241 |         1 |
| CUST00901  | Krishna Rao          | 2026-04-22    |           240 |         1 |
| CUST02646  | Ananya Tiwari        | 2026-04-22    |           240 |         1 |
| CUST04017  | Kunal Malhotra       | 2026-04-22    |           240 |         1 |
| CUST01377  | Saanvi Tiwari        | 2026-04-23    |           239 |         1 |
| CUST02930  | Tara Rao             | 2026-04-23    |           239 |         1 |
| CUST04311  | Siddharth Gupta      | 2026-04-23    |           239 |         1 |
| CUST00729  | Maya Verma           | 2026-04-24    |           238 |         1 |
| CUST02933  | Tara Bansal          | 2026-04-24    |           238 |         1 |
| CUST04116  | Tanvi Iyer           | 2026-04-24    |           238 |         1 |
| CUST04535  | Priya Desai          | 2026-04-24    |           238 |         1 |
| CUST04794  | Vivaan Bhat          | 2026-04-24    |           238 |         1 |
| CUST03399  | Neha Saxena          | 2026-04-25    |           237 |         1 |
| CUST03486  | Sophia Reddy         | 2026-04-25    |           237 |         1 |
| CUST03630  | Siddharth Reddy      | 2026-04-25    |           237 |         1 |
| CUST04146  | Vihaan Kumar         | 2026-04-25    |           237 |         1 |
| CUST00085  | Tanvi Gupta          | 2026-04-26    |           236 |         1 |
| CUST00626  | Aditya Gupta         | 2026-04-26    |           236 |         1 |
| CUST01761  | Pari Menon           | 2026-04-26    |           236 |         1 |
| CUST01983  | Vihaan Saxena        | 2026-04-26    |           236 |         1 |
| CUST03209  | Pooja Sen            | 2026-04-26    |           236 |         1 |
| CUST03530  | Maya Patel           | 2026-04-26    |           236 |         1 |
| CUST04598  | Sophia Sen           | 2026-04-26    |           236 |         1 |
| CUST04983  | Divya Verma          | 2026-04-26    |           236 |         1 |
| CUST00817  | Olivia Kumar         | 2026-04-27    |           235 |         1 |
| CUST00973  | Noah Joshi           | 2026-04-27    |           235 |         1 |
| CUST01641  | Vihaan Chatterjee    | 2026-04-27    |           235 |         1 |
| CUST03129  | Kunal Chopra         | 2026-04-27    |           235 |         1 |
| CUST03270  | Anvi Pandey          | 2026-04-27    |           235 |         1 |
| CUST04164  | Emma Kapoor          | 2026-04-27    |           235 |         1 |
| CUST04767  | Liam Mehta           | 2026-04-27    |           235 |         1 |
| CUST01919  | Liam Chopra          | 2026-04-28    |           234 |         1 |
| CUST04742  | Anvi Nair            | 2026-04-28    |           234 |         1 |
| CUST01396  | Tanvi Sharma         | 2026-04-29    |           233 |         1 |
| CUST02355  | Sara Desai           | 2026-04-29    |           233 |         1 |
| CUST03032  | Isha Kulkarni        | 2026-04-29    |           233 |         1 |
| CUST03468  | Siddharth Bose       | 2026-04-29    |           233 |         1 |
| CUST04021  | Neha Menon           | 2026-04-30    |           232 |         1 |
| CUST04316  | Meera Bansal         | 2026-04-30    |           232 |         1 |
| CUST04418  | Myra Singh           | 2026-04-30    |           232 |         1 |
| CUST01233  | Pooja Verma          | 2026-05-01    |           231 |         1 |
| CUST01907  | Aditya Bhat          | 2026-05-01    |           231 |         1 |
| CUST03392  | Riya Iyer            | 2026-05-01    |           231 |         1 |
| CUST04043  | Reyansh Chopra       | 2026-05-01    |           231 |         1 |
| CUST04991  | Amit Sen             | 2026-05-01    |           231 |         1 |
| CUST03643  | Aarav Sen            | 2026-05-02    |           230 |         1 |
| CUST03809  | Divya Iyer           | 2026-05-02    |           230 |         1 |
| CUST03885  | Kavya Nair           | 2026-05-02    |           230 |         1 |
| CUST04098  | Sophia Pillai        | 2026-05-02    |           230 |         1 |
| CUST04619  | Priya Mishra         | 2026-05-02    |           230 |         1 |
| CUST04650  | Arjun Sen            | 2026-05-02    |           230 |         1 |
| CUST01065  | Sara Saxena          | 2026-05-03    |           229 |         1 |
| CUST02806  | Dev Kapoor           | 2026-05-03    |           229 |         1 |
| CUST03459  | Diya Mehta           | 2026-05-03    |           229 |         1 |
| CUST03641  | Sneha Agarwal        | 2026-05-03    |           229 |         1 |
| CUST04137  | Kunal Singh          | 2026-05-03    |           229 |         1 |
| CUST04720  | Aditya Chopra        | 2026-05-03    |           229 |         1 |
| CUST02248  | Kabir Das            | 2026-05-04    |           228 |         1 |
| CUST02374  | Sara Chopra          | 2026-05-04    |           228 |         1 |
| CUST02610  | Vikram Chopra        | 2026-05-04    |           228 |         1 |
| CUST00075  | Aarav Patel          | 2026-05-05    |           227 |         1 |
| CUST03028  | Nikhil Singh         | 2026-05-05    |           227 |         1 |
| CUST04084  | Myra Nair            | 2026-05-05    |           227 |         1 |
| CUST04133  | Karan Pillai         | 2026-05-05    |           227 |         1 |
| CUST00485  | Zara Bose            | 2026-05-06    |           226 |         1 |
| CUST00564  | Sai Menon            | 2026-05-06    |           226 |         1 |
| CUST00842  | Kunal Menon          | 2026-05-06    |           226 |         1 |
| CUST02416  | Harsh Mishra         | 2026-05-06    |           226 |         1 |
| CUST02704  | Shruti Desai         | 2026-05-06    |           226 |         1 |
| CUST02820  | Sai Tiwari           | 2026-05-06    |           226 |         1 |
| CUST00630  | Nisha Gupta          | 2026-05-07    |           225 |         1 |
| CUST01975  | Arjun Mehta          | 2026-05-07    |           225 |         1 |
| CUST03495  | Sai Bhat             | 2026-05-07    |           225 |         1 |
| CUST00286  | Riya Sen             | 2026-05-08    |           224 |         1 |
| CUST00507  | Zara Bose            | 2026-05-08    |           224 |         1 |
| CUST01151  | Kabir Saxena         | 2026-05-08    |           224 |         1 |
| CUST01374  | Ayaan Menon          | 2026-05-08    |           224 |         1 |
| CUST01522  | Saanvi Mehta         | 2026-05-08    |           224 |         1 |
| CUST00178  | Varun Reddy          | 2026-05-09    |           223 |         1 |
| CUST00446  | Maya Sharma          | 2026-05-09    |           223 |         1 |
| CUST02672  | Tara Pandey          | 2026-05-09    |           223 |         1 |
| CUST02982  | Kunal Saxena         | 2026-05-09    |           223 |         1 |
| CUST04835  | Shruti Pandey        | 2026-05-09    |           223 |         1 |
| CUST04331  | Nisha Chopra         | 2026-05-10    |           222 |         1 |
| CUST04932  | Sai Menon            | 2026-05-10    |           222 |         1 |
| CUST00015  | Diya Sen             | 2026-05-11    |           221 |         1 |
| CUST00978  | Aadhya Kulkarni      | 2026-05-11    |           221 |         1 |
| CUST03440  | Dev Menon            | 2026-05-11    |           221 |         1 |
| CUST00983  | Dev Kapoor           | 2026-05-12    |           220 |         1 |
| CUST01311  | Saanvi Pillai        | 2026-05-12    |           220 |         1 |
| CUST01669  | Anvi Nair            | 2026-05-12    |           220 |         1 |
| CUST03823  | Meera Tiwari         | 2026-05-12    |           220 |         1 |
| CUST00504  | Sneha Kulkarni       | 2026-05-13    |           219 |         1 |
| CUST02311  | Vikram Mishra        | 2026-05-13    |           219 |         1 |
| CUST03213  | Zara Verma           | 2026-05-13    |           219 |         1 |
| CUST04577  | Aadhya Menon         | 2026-05-13    |           219 |         1 |
| CUST04907  | Krishna Joshi        | 2026-05-13    |           219 |         1 |
| CUST00017  | Emma Bose            | 2026-05-14    |           218 |         1 |
| CUST01603  | Aarav Bhat           | 2026-05-14    |           218 |         1 |
| CUST01926  | Reyansh Pandey       | 2026-05-14    |           218 |         1 |
| CUST04301  | Tanvi Bhat           | 2026-05-14    |           218 |         1 |
| CUST04112  | Tanvi Das            | 2026-05-15    |           217 |         1 |
| CUST02120  | Sara Pandey          | 2026-05-16    |           216 |         1 |
| CUST02307  | Krishna Malhotra     | 2026-05-16    |           216 |         1 |
| CUST02938  | Kavya Saxena         | 2026-05-16    |           216 |         1 |
| CUST02948  | Isha Malhotra        | 2026-05-16    |           216 |         1 |
| CUST03933  | Aarav Mishra         | 2026-05-16    |           216 |         1 |
| CUST04848  | Sara Das             | 2026-05-16    |           216 |         1 |
| CUST01070  | Varun Pandey         | 2026-05-17    |           215 |         1 |
| CUST01164  | Pooja Verma          | 2026-05-17    |           215 |         1 |
| CUST01172  | Aadhya Singh         | 2026-05-17    |           215 |         1 |
| CUST01874  | Sneha Iyer           | 2026-05-17    |           215 |         1 |
| CUST04668  | Divya Verma          | 2026-05-17    |           215 |         1 |
| CUST00267  | Vikram Tiwari        | 2026-05-18    |           214 |         1 |
| CUST02207  | Siddharth Kumar      | 2026-05-18    |           214 |         1 |
| CUST04480  | Siddharth Bansal     | 2026-05-18    |           214 |         1 |
| CUST02913  | Dev Joshi            | 2026-05-19    |           213 |         1 |
| CUST00780  | Sneha Sen            | 2026-05-21    |           211 |         1 |
| CUST00865  | Siddharth Chatterjee | 2026-05-21    |           211 |         1 |
| CUST01415  | Zara Kumar           | 2026-05-21    |           211 |         1 |
| CUST03395  | Kavya Kapoor         | 2026-05-21    |           211 |         1 |
| CUST04163  | Zara Malhotra        | 2026-05-21    |           211 |         1 |
| CUST04271  | Diya Kapoor          | 2026-05-21    |           211 |         1 |
| CUST01448  | Amit Pandey          | 2026-05-22    |           210 |         1 |
| CUST02116  | Pari Mishra          | 2026-05-22    |           210 |         1 |
| CUST02965  | Siddharth Agarwal    | 2026-05-22    |           210 |         1 |
| CUST04290  | Emma Joshi           | 2026-05-22    |           210 |         1 |
| CUST04438  | Pari Mishra          | 2026-05-22    |           210 |         1 |
| CUST00448  | Vihaan Saxena        | 2026-05-23    |           209 |         1 |
| CUST03466  | Shruti Chatterjee    | 2026-05-23    |           209 |         1 |
| CUST04065  | Aarav Chopra         | 2026-05-23    |           209 |         1 |
| CUST01965  | Ananya Kulkarni      | 2026-05-24    |           208 |         1 |
| CUST02520  | Riya Malhotra        | 2026-05-24    |           208 |         1 |
| CUST04190  | Ayaan Tiwari         | 2026-05-24    |           208 |         1 |
| CUST02008  | Sophia Rao           | 2026-05-25    |           207 |         1 |
| CUST02306  | Zara Chopra          | 2026-05-25    |           207 |         1 |
| CUST02766  | Myra Malhotra        | 2026-05-25    |           207 |         1 |
| CUST03762  | Varun Chopra         | 2026-05-25    |           207 |         1 |
| CUST01155  | Kunal Nair           | 2026-05-26    |           206 |         1 |
| CUST03154  | Noah Kapoor          | 2026-05-26    |           206 |         1 |
| CUST04020  | Pari Das             | 2026-05-26    |           206 |         1 |
| CUST04088  | Zara Agarwal         | 2026-05-26    |           206 |         1 |
| CUST01508  | Kabir Tiwari         | 2026-05-27    |           205 |         1 |
| CUST02650  | Nisha Singh          | 2026-05-27    |           205 |         1 |
| CUST03100  | Anvi Kapoor          | 2026-05-27    |           205 |         1 |
| CUST04249  | Nikhil Pillai        | 2026-05-27    |           205 |         1 |
| CUST04462  | Riya Kulkarni        | 2026-05-27    |           205 |         1 |
| CUST00691  | Meera Mishra         | 2026-05-28    |           204 |         1 |
| CUST02471  | Vihaan Pandey        | 2026-05-28    |           204 |         1 |
| CUST03843  | Vihaan Mehta         | 2026-05-28    |           204 |         1 |
| CUST04748  | Rahul Iyer           | 2026-05-29    |           203 |         1 |
| CUST04922  | Siddharth Bhat       | 2026-05-29    |           203 |         1 |
| CUST04931  | Nisha Gupta          | 2026-05-30    |           202 |         1 |
| CUST01709  | Olivia Bansal        | 2026-05-31    |           201 |         1 |
| CUST02417  | Sneha Desai          | 2026-05-31    |           201 |         1 |
| CUST03498  | Aadhya Tiwari        | 2026-05-31    |           201 |         1 |
| CUST04102  | Varun Singh          | 2026-05-31    |           201 |         1 |
| CUST00905  | Kunal Tiwari         | 2026-06-01    |           200 |         1 |
| CUST02493  | Myra Reddy           | 2026-06-01    |           200 |         1 |
| CUST00044  | Siddharth Singh      | 2026-06-02    |           199 |         1 |
| CUST00125  | Tanvi Sharma         | 2026-06-02    |           199 |         1 |
| CUST03012  | Karan Singh          | 2026-06-02    |           199 |         1 |
| CUST03021  | Sneha Mishra         | 2026-06-02    |           199 |         1 |
| CUST03659  | Olivia Saxena        | 2026-06-02    |           199 |         1 |
| CUST03836  | Sai Kapoor           | 2026-06-02    |           199 |         1 |
| CUST04226  | Maya Iyer            | 2026-06-02    |           199 |         1 |
| CUST04449  | Siddharth Sen        | 2026-06-02    |           199 |         1 |
| CUST00157  | Dev Verma            | 2026-06-03    |           198 |         1 |
| CUST01244  | Riya Iyer            | 2026-06-03    |           198 |         1 |
| CUST01547  | Vihaan Desai         | 2026-06-03    |           198 |         1 |
| CUST01982  | Sara Verma           | 2026-06-03    |           198 |         1 |
| CUST02863  | Rohan Patel          | 2026-06-03    |           198 |         1 |
| CUST03485  | Karan Sharma         | 2026-06-03    |           198 |         1 |
| CUST04496  | Karan Pandey         | 2026-06-03    |           198 |         1 |
| CUST00421  | Arjun Rao            | 2026-06-04    |           197 |         1 |
| CUST01567  | Rohan Bhat           | 2026-06-04    |           197 |         1 |
| CUST01769  | Emma Sharma          | 2026-06-04    |           197 |         1 |
| CUST03777  | Rohan Bose           | 2026-06-04    |           197 |         1 |
| CUST04505  | Isha Patel           | 2026-06-04    |           197 |         1 |
| CUST00304  | Vivaan Tiwari        | 2026-06-05    |           196 |         1 |
| CUST02452  | Kunal Sharma         | 2026-06-05    |           196 |         1 |
| CUST03411  | Siddharth Chopra     | 2026-06-05    |           196 |         1 |
| CUST00690  | Sara Mishra          | 2026-06-06    |           195 |         1 |
| CUST02063  | Neha Iyer            | 2026-06-06    |           195 |         1 |
| CUST02774  | Vikram Singh         | 2026-06-06    |           195 |         1 |
| CUST02871  | Saanvi Iyer          | 2026-06-06    |           195 |         1 |
| CUST00275  | Arjun Bhat           | 2026-06-07    |           194 |         1 |
| CUST00409  | Sneha Mehta          | 2026-06-07    |           194 |         1 |
| CUST01373  | Nisha Bansal         | 2026-06-07    |           194 |         1 |
| CUST03190  | Vikram Mehta         | 2026-06-08    |           193 |         1 |
| CUST03673  | Vikram Verma         | 2026-06-08    |           193 |         1 |
| CUST04081  | Reyansh Chopra       | 2026-06-08    |           193 |         1 |
| CUST00047  | Isha Agarwal         | 2026-06-09    |           192 |         1 |
| CUST00161  | Krishna Kapoor       | 2026-06-09    |           192 |         1 |
| CUST00232  | Neha Rao             | 2026-06-09    |           192 |         1 |
| CUST01236  | Liam Bose            | 2026-06-09    |           192 |         1 |
| CUST01291  | Amit Rao             | 2026-06-09    |           192 |         1 |
| CUST01833  | Nikhil Bansal        | 2026-06-09    |           192 |         1 |
| CUST02738  | Pooja Malhotra       | 2026-06-09    |           192 |         1 |
| CUST02888  | Ananya Saxena        | 2026-06-09    |           192 |         1 |
| CUST03152  | Aditya Sen           | 2026-06-09    |           192 |         1 |
| CUST03738  | Anvi Chatterjee      | 2026-06-09    |           192 |         1 |
| CUST03931  | Sophia Mehta         | 2026-06-09    |           192 |         1 |
| CUST04419  | Rahul Chatterjee     | 2026-06-09    |           192 |         1 |
| CUST00018  | Dev Mishra           | 2026-06-10    |           191 |         1 |
| CUST01531  | Pari Chopra          | 2026-06-10    |           191 |         1 |
| CUST02960  | Krishna Patel        | 2026-06-10    |           191 |         1 |
| CUST04214  | Krishna Pillai       | 2026-06-10    |           191 |         1 |
| CUST04825  | Tara Pillai          | 2026-06-10    |           191 |         1 |
| CUST00673  | Isha Kapoor          | 2026-06-11    |           190 |         1 |
| CUST00805  | Rohan Malhotra       | 2026-06-11    |           190 |         1 |
| CUST01270  | Karan Bhat           | 2026-06-11    |           190 |         1 |
| CUST01906  | Kavya Nair           | 2026-06-11    |           190 |         1 |
| CUST01980  | Dev Rao              | 2026-06-11    |           190 |         1 |
| CUST02685  | Aarav Iyer           | 2026-06-11    |           190 |         1 |
| CUST03322  | Zara Nair            | 2026-06-11    |           190 |         1 |
| CUST04093  | Sneha Kulkarni       | 2026-06-11    |           190 |         1 |
| CUST04737  | Sneha Iyer           | 2026-06-11    |           190 |         1 |
| CUST00207  | Varun Bansal         | 2026-06-12    |           189 |         1 |
| CUST01818  | Krishna Bansal       | 2026-06-12    |           189 |         1 |
| CUST01999  | Aditya Bansal        | 2026-06-12    |           189 |         1 |
| CUST02846  | Nisha Tiwari         | 2026-06-12    |           189 |         1 |
| CUST04753  | Varun Agarwal        | 2026-06-12    |           189 |         1 |
| CUST01437  | Aditya Patel         | 2026-06-13    |           188 |         1 |
| CUST02002  | Divya Patel          | 2026-06-13    |           188 |         1 |
| CUST03358  | Maya Mehta           | 2026-06-13    |           188 |         1 |
| CUST04437  | Zara Kulkarni        | 2026-06-13    |           188 |         1 |
| CUST04961  | Harsh Pandey         | 2026-06-13    |           188 |         1 |
| CUST01029  | Pooja Tiwari         | 2026-06-14    |           187 |         1 |
| CUST02335  | Vihaan Rao           | 2026-06-14    |           187 |         1 |
| CUST02604  | Shruti Mishra        | 2026-06-14    |           187 |         1 |
| CUST02780  | Vivaan Kapoor        | 2026-06-14    |           187 |         1 |
| CUST02890  | Nikhil Menon         | 2026-06-14    |           187 |         1 |
| CUST04866  | Kavya Verma          | 2026-06-14    |           187 |         1 |
| CUST01792  | Isha Iyer            | 2026-06-15    |           186 |         1 |
| CUST03251  | Emma Pillai          | 2026-06-15    |           186 |         1 |
| CUST04237  | Arjun Malhotra       | 2026-06-15    |           186 |         1 |
| CUST04296  | Sai Agarwal          | 2026-06-15    |           186 |         1 |
| CUST00957  | Aditya Chatterjee    | 2026-06-16    |           185 |         1 |
| CUST02990  | Pooja Kumar          | 2026-06-16    |           185 |         1 |
| CUST00272  | Pooja Nair           | 2026-06-17    |           184 |         1 |
| CUST00558  | Siddharth Mehta      | 2026-06-17    |           184 |         1 |
| CUST00712  | Tanvi Saxena         | 2026-06-17    |           184 |         1 |
| CUST01529  | Siddharth Desai      | 2026-06-17    |           184 |         1 |
| CUST01594  | Varun Chatterjee     | 2026-06-17    |           184 |         1 |
| CUST03571  | Aarav Patel          | 2026-06-17    |           184 |         1 |
| CUST04212  | Shruti Mehta         | 2026-06-17    |           184 |         1 |
| CUST04522  | Zara Verma           | 2026-06-17    |           184 |         1 |
| CUST00909  | Ananya Saxena        | 2026-06-18    |           183 |         1 |
| CUST04254  | Maya Verma           | 2026-06-18    |           183 |         1 |
| CUST04891  | Ananya Desai         | 2026-06-18    |           183 |         1 |
| CUST00660  | Saanvi Mehta         | 2026-06-19    |           182 |         1 |
| CUST02297  | Liam Verma           | 2026-06-19    |           182 |         1 |
| CUST03594  | Aadhya Desai         | 2026-06-19    |           182 |         1 |
| CUST03971  | Karan Iyer           | 2026-06-19    |           182 |         1 |
| CUST04243  | Myra Sen             | 2026-06-19    |           182 |         1 |
| CUST00135  | Meera Iyer           | 2026-06-20    |           181 |         1 |
| CUST00679  | Neha Bose            | 2026-06-20    |           181 |         1 |
| CUST00992  | Pooja Pandey         | 2026-06-20    |           181 |         1 |
| CUST01574  | Zara Das             | 2026-06-20    |           181 |         1 |
| CUST02455  | Isha Tiwari          | 2026-06-20    |           181 |         1 |
| CUST03648  | Priya Menon          | 2026-06-20    |           181 |         1 |
| CUST04153  | Ishaan Kulkarni      | 2026-06-20    |           181 |         1 |
| CUST04200  | Aditya Bansal        | 2026-06-20    |           181 |         1 |
| CUST00115  | Dev Saxena           | 2026-06-21    |           180 |         1 |
| CUST01875  | Neha Menon           | 2026-06-21    |           180 |         1 |
| CUST03042  | Tanvi Mishra         | 2026-06-21    |           180 |         1 |
| CUST00037  | Vihaan Verma         | 2026-06-22    |           179 |         1 |
| CUST00408  | Pooja Reddy          | 2026-06-22    |           179 |         1 |
| CUST00928  | Tara Das             | 2026-06-22    |           179 |         1 |
| CUST02955  | Olivia Gupta         | 2026-06-22    |           179 |         1 |
| CUST03832  | Sara Verma           | 2026-06-22    |           179 |         1 |
| CUST04479  | Myra Nair            | 2026-06-22    |           179 |         1 |
| CUST00307  | Sneha Mehta          | 2026-06-23    |           178 |         1 |
| CUST00752  | Neha Agarwal         | 2026-06-23    |           178 |         1 |
| CUST01102  | Kavya Saxena         | 2026-06-23    |           178 |         1 |
| CUST02178  | Meera Gupta          | 2026-06-23    |           178 |         1 |
| CUST02793  | Saanvi Kulkarni      | 2026-06-23    |           178 |         1 |
| CUST03106  | Diya Sharma          | 2026-06-23    |           178 |         1 |
| CUST04481  | Isha Iyer            | 2026-06-23    |           178 |         1 |
| CUST00539  | Zara Reddy           | 2026-06-24    |           177 |         1 |
| CUST00956  | Amit Chopra          | 2026-06-24    |           177 |         1 |
| CUST00985  | Siddharth Verma      | 2026-06-24    |           177 |         1 |
| CUST03146  | Emma Mishra          | 2026-06-24    |           177 |         1 |
| CUST03456  | Liam Singh           | 2026-06-24    |           177 |         1 |
| CUST03620  | Nisha Das            | 2026-06-24    |           177 |         1 |
| CUST04895  | Sophia Joshi         | 2026-06-24    |           177 |         1 |
| CUST00300  | Isha Joshi           | 2026-06-25    |           176 |         1 |
| CUST01262  | Aadhya Joshi         | 2026-06-25    |           176 |         1 |
| CUST01912  | Meera Chatterjee     | 2026-06-25    |           176 |         1 |
| CUST02382  | Olivia Malhotra      | 2026-06-25    |           176 |         1 |
| CUST04930  | Meera Nair           | 2026-06-25    |           176 |         1 |
| CUST00315  | Shruti Bose          | 2026-06-26    |           175 |         1 |
| CUST00434  | Meera Kapoor         | 2026-06-26    |           175 |         1 |
| CUST00435  | Nikhil Sharma        | 2026-06-26    |           175 |         1 |
| CUST00561  | Vivaan Bansal        | 2026-06-26    |           175 |         1 |
| CUST01630  | Rohan Menon          | 2026-06-26    |           175 |         1 |
| CUST03127  | Divya Pandey         | 2026-06-26    |           175 |         1 |
| CUST04889  | Dev Bhat             | 2026-06-26    |           175 |         1 |
| CUST00754  | Riya Reddy           | 2026-06-27    |           174 |         1 |
| CUST03696  | Saanvi Tiwari        | 2026-06-27    |           174 |         1 |
| CUST00061  | Nikhil Patel         | 2026-06-28    |           173 |         1 |
| CUST03646  | Sai Iyer             | 2026-06-28    |           173 |         1 |
| CUST03806  | Vivaan Bose          | 2026-06-28    |           173 |         1 |
| CUST04618  | Divya Reddy          | 2026-06-28    |           173 |         1 |
| CUST00602  | Aarav Mehta          | 2026-06-29    |           172 |         1 |
| CUST01301  | Ishaan Gupta         | 2026-06-29    |           172 |         1 |
| CUST01814  | Karan Bansal         | 2026-06-29    |           172 |         1 |
| CUST02524  | Meera Tiwari         | 2026-06-29    |           172 |         1 |
| CUST03017  | Pari Pillai          | 2026-06-29    |           172 |         1 |
| CUST03887  | Riya Saxena          | 2026-06-29    |           172 |         1 |
| CUST04513  | Saanvi Kumar         | 2026-06-29    |           172 |         1 |
| CUST04532  | Vihaan Chatterjee    | 2026-06-29    |           172 |         1 |
| CUST04561  | Amit Das             | 2026-06-29    |           172 |         1 |
| CUST04708  | Ananya Mishra        | 2026-06-29    |           172 |         1 |
| CUST02589  | Sneha Malhotra       | 2026-06-30    |           171 |         1 |
| CUST02867  | Karan Chatterjee     | 2026-06-30    |           171 |         1 |
| CUST04756  | Rohan Chatterjee     | 2026-06-30    |           171 |         1 |
| CUST01521  | Kunal Mehta          | 2026-07-01    |           170 |         1 |
| CUST02400  | Noah Pandey          | 2026-07-01    |           170 |         1 |
| CUST04208  | Aadhya Chatterjee    | 2026-07-01    |           170 |         1 |
| CUST01789  | Aditya Kulkarni      | 2026-07-02    |           169 |         1 |
| CUST03611  | Tara Iyer            | 2026-07-02    |           169 |         1 |
| CUST03707  | Reyansh Rao          | 2026-07-02    |           169 |         1 |
| CUST04987  | Priya Das            | 2026-07-02    |           169 |         1 |
| CUST00545  | Liam Nair            | 2026-07-03    |           168 |         1 |
| CUST00713  | Amit Kumar           | 2026-07-03    |           168 |         1 |
| CUST02673  | Olivia Nair          | 2026-07-03    |           168 |         1 |
| CUST04285  | Neha Gupta           | 2026-07-03    |           168 |         1 |
| CUST04729  | Shruti Menon         | 2026-07-03    |           168 |         1 |
| CUST00509  | Nisha Malhotra       | 2026-07-04    |           167 |         1 |
| CUST01302  | Saanvi Gupta         | 2026-07-04    |           167 |         1 |
| CUST03509  | Siddharth Patel      | 2026-07-04    |           167 |         1 |
| CUST03780  | Neha Malhotra        | 2026-07-04    |           167 |         1 |
| CUST01375  | Emma Sen             | 2026-07-05    |           166 |         1 |
| CUST01553  | Isha Verma           | 2026-07-05    |           166 |         1 |
| CUST01864  | Rahul Pillai         | 2026-07-05    |           166 |         1 |
| CUST02078  | Dev Agarwal          | 2026-07-05    |           166 |         1 |
| CUST02110  | Kabir Bhat           | 2026-07-05    |           166 |         1 |
| CUST00005  | Riya Pillai          | 2026-07-06    |           165 |         1 |
| CUST00324  | Neha Saxena          | 2026-07-06    |           165 |         1 |
| CUST01786  | Kavya Iyer           | 2026-07-06    |           165 |         1 |
| CUST02201  | Sara Bhat            | 2026-07-06    |           165 |         1 |
| CUST03244  | Arjun Sen            | 2026-07-06    |           165 |         1 |
| CUST01752  | Zara Mehta           | 2026-07-07    |           164 |         1 |
| CUST01784  | Maya Mehta           | 2026-07-07    |           164 |         1 |
| CUST02234  | Saanvi Nair          | 2026-07-07    |           164 |         1 |
| CUST03094  | Neha Bansal          | 2026-07-07    |           164 |         1 |
| CUST03378  | Kunal Mishra         | 2026-07-07    |           164 |         1 |
| CUST00585  | Neha Joshi           | 2026-07-08    |           163 |         1 |
| CUST00824  | Olivia Mehta         | 2026-07-08    |           163 |         1 |
| CUST02856  | Sai Chatterjee       | 2026-07-08    |           163 |         1 |
| CUST02949  | Vikram Bansal        | 2026-07-08    |           163 |         1 |
| CUST03968  | Sara Menon           | 2026-07-08    |           163 |         1 |
| CUST04124  | Diya Chatterjee      | 2026-07-08    |           163 |         1 |
| CUST04778  | Pooja Pandey         | 2026-07-08    |           163 |         1 |
| CUST00388  | Emma Kulkarni        | 2026-07-09    |           162 |         1 |
| CUST03108  | Noah Saxena          | 2026-07-09    |           162 |         1 |
| CUST04716  | Nikhil Pandey        | 2026-07-09    |           162 |         1 |
| CUST02404  | Kunal Mishra         | 2026-07-10    |           161 |         1 |
| CUST03482  | Vikram Desai         | 2026-07-10    |           161 |         1 |
| CUST01310  | Zara Mishra          | 2026-07-11    |           160 |         1 |
| CUST02626  | Tara Mishra          | 2026-07-11    |           160 |         1 |
| CUST02745  | Krishna Rao          | 2026-07-11    |           160 |         1 |
| CUST03558  | Kavya Chatterjee     | 2026-07-11    |           160 |         1 |
| CUST00372  | Siddharth Chopra     | 2026-07-12    |           159 |         1 |
| CUST00867  | Sophia Verma         | 2026-07-12    |           159 |         1 |
| CUST02717  | Anvi Patel           | 2026-07-12    |           159 |         1 |
| CUST00692  | Myra Malhotra        | 2026-07-13    |           158 |         1 |
| CUST02026  | Isha Malhotra        | 2026-07-13    |           158 |         1 |
| CUST02599  | Aditya Iyer          | 2026-07-13    |           158 |         1 |
| CUST02976  | Meera Mishra         | 2026-07-13    |           158 |         1 |
| CUST03345  | Sara Patel           | 2026-07-13    |           158 |         1 |
| CUST03472  | Pooja Bansal         | 2026-07-13    |           158 |         1 |
| CUST00206  | Siddharth Patel      | 2026-07-14    |           157 |         1 |
| CUST00308  | Amit Sen             | 2026-07-14    |           157 |         1 |
| CUST02903  | Ishaan Tiwari        | 2026-07-14    |           157 |         1 |
| CUST03797  | Sophia Bose          | 2026-07-14    |           157 |         1 |
| CUST03901  | Ayaan Das            | 2026-07-14    |           157 |         1 |
| CUST04023  | Meera Sen            | 2026-07-14    |           157 |         1 |
| CUST00586  | Emma Verma           | 2026-07-15    |           156 |         1 |
| CUST01002  | Sneha Chatterjee     | 2026-07-15    |           156 |         1 |
| CUST02174  | Anvi Iyer            | 2026-07-15    |           156 |         1 |
| CUST02942  | Saanvi Kulkarni      | 2026-07-15    |           156 |         1 |
| CUST01333  | Rohan Kumar          | 2026-07-16    |           155 |         1 |
| CUST01722  | Aadhya Bose          | 2026-07-16    |           155 |         1 |
| CUST02179  | Aditya Mehta         | 2026-07-16    |           155 |         1 |
| CUST04282  | Emma Das             | 2026-07-16    |           155 |         1 |
| CUST00235  | Vikram Chopra        | 2026-07-17    |           154 |         1 |
| CUST01482  | Divya Rao            | 2026-07-17    |           154 |         1 |
| CUST01734  | Reyansh Menon        | 2026-07-17    |           154 |         1 |
| CUST01866  | Maya Iyer            | 2026-07-17    |           154 |         1 |
| CUST02300  | Karan Sharma         | 2026-07-17    |           154 |         1 |
| CUST02796  | Noah Tiwari          | 2026-07-17    |           154 |         1 |
| CUST03174  | Kavya Kumar          | 2026-07-17    |           154 |         1 |
| CUST03296  | Tanvi Joshi          | 2026-07-17    |           154 |         1 |
| CUST03852  | Zara Verma           | 2026-07-17    |           154 |         1 |
| CUST04579  | Kabir Bansal         | 2026-07-17    |           154 |         1 |
| CUST04602  | Kunal Das            | 2026-07-17    |           154 |         1 |
| CUST01580  | Emma Malhotra        | 2026-07-18    |           153 |         1 |
| CUST01915  | Neha Rao             | 2026-07-18    |           153 |         1 |
| CUST03756  | Aarav Chopra         | 2026-07-18    |           153 |         1 |
| CUST03860  | Ananya Patel         | 2026-07-18    |           153 |         1 |
| CUST04646  | Ishaan Sharma        | 2026-07-18    |           153 |         1 |
| CUST04733  | Aditya Joshi         | 2026-07-18    |           153 |         1 |
| CUST00963  | Anvi Mehta           | 2026-07-19    |           152 |         1 |
| CUST01435  | Anvi Menon           | 2026-07-19    |           152 |         1 |
| CUST01568  | Tanvi Chopra         | 2026-07-19    |           152 |         1 |
| CUST03292  | Sai Chatterjee       | 2026-07-19    |           152 |         1 |
| CUST04694  | Sophia Mishra        | 2026-07-19    |           152 |         1 |
| CUST00761  | Neha Pillai          | 2026-07-20    |           151 |         1 |
| CUST00882  | Saanvi Kulkarni      | 2026-07-20    |           151 |         1 |
| CUST03785  | Pari Sharma          | 2026-07-20    |           151 |         1 |
| CUST04138  | Olivia Agarwal       | 2026-07-20    |           151 |         1 |
| CUST04248  | Priya Tiwari         | 2026-07-20    |           151 |         1 |
| CUST00040  | Amit Das             | 2026-07-21    |           150 |         1 |
| CUST00616  | Aadhya Chopra        | 2026-07-21    |           150 |         1 |
| CUST01003  | Sara Das             | 2026-07-21    |           150 |         1 |
| CUST01289  | Vihaan Singh         | 2026-07-21    |           150 |         1 |
| CUST01822  | Ananya Verma         | 2026-07-21    |           150 |         1 |
| CUST01892  | Aadhya Saxena        | 2026-07-21    |           150 |         1 |
| CUST03077  | Kunal Kumar          | 2026-07-21    |           150 |         1 |
| CUST03140  | Noah Das             | 2026-07-21    |           150 |         1 |
| CUST03583  | Vihaan Malhotra      | 2026-07-21    |           150 |         1 |
| CUST00271  | Amit Desai           | 2026-07-22    |           149 |         1 |
| CUST00770  | Maya Pillai          | 2026-07-22    |           149 |         1 |
| CUST01361  | Arjun Bhat           | 2026-07-22    |           149 |         1 |
| CUST01780  | Shruti Nair          | 2026-07-22    |           149 |         1 |
| CUST01974  | Harsh Pandey         | 2026-07-22    |           149 |         1 |
| CUST02858  | Kunal Bansal         | 2026-07-22    |           149 |         1 |
| CUST04075  | Emma Agarwal         | 2026-07-22    |           149 |         1 |
| CUST00294  | Diya Das             | 2026-07-23    |           148 |         1 |
| CUST00468  | Pari Mishra          | 2026-07-23    |           148 |         1 |
| CUST00643  | Priya Bansal         | 2026-07-23    |           148 |         1 |
| CUST01452  | Neha Chopra          | 2026-07-23    |           148 |         1 |
| CUST01931  | Vivaan Chatterjee    | 2026-07-23    |           148 |         1 |
| CUST02057  | Tara Iyer            | 2026-07-23    |           148 |         1 |
| CUST02379  | Emma Chopra          | 2026-07-23    |           148 |         1 |
| CUST02582  | Reyansh Mishra       | 2026-07-23    |           148 |         1 |
| CUST03664  | Reyansh Malhotra     | 2026-07-23    |           148 |         1 |
| CUST04968  | Ayaan Nair           | 2026-07-23    |           148 |         1 |
| CUST00649  | Rahul Chopra         | 2026-07-24    |           147 |         1 |
| CUST01820  | Sai Chopra           | 2026-07-24    |           147 |         1 |
| CUST03208  | Ayaan Tiwari         | 2026-07-24    |           147 |         1 |
| CUST03533  | Myra Verma           | 2026-07-24    |           147 |         1 |
| CUST03835  | Rohan Sen            | 2026-07-24    |           147 |         1 |
| CUST01608  | Meera Malhotra       | 2026-07-25    |           146 |         1 |
| CUST01635  | Sophia Bansal        | 2026-07-25    |           146 |         1 |
| CUST02054  | Maya Menon           | 2026-07-25    |           146 |         1 |
| CUST01964  | Maya Chopra          | 2026-07-26    |           145 |         1 |
| CUST02314  | Liam Tiwari          | 2026-07-26    |           145 |         1 |
| CUST03335  | Ishaan Patel         | 2026-07-26    |           145 |         1 |
| CUST04073  | Myra Bose            | 2026-07-26    |           145 |         1 |
| CUST04384  | Meera Desai          | 2026-07-26    |           145 |         1 |
| CUST00771  | Tanvi Kumar          | 2026-07-27    |           144 |         1 |
| CUST01499  | Nikhil Kapoor        | 2026-07-27    |           144 |         1 |
| CUST03197  | Sophia Agarwal       | 2026-07-27    |           144 |         1 |
| CUST03796  | Krishna Agarwal      | 2026-07-27    |           144 |         1 |
| CUST00487  | Anvi Malhotra        | 2026-07-28    |           143 |         1 |
| CUST00548  | Sophia Iyer          | 2026-07-28    |           143 |         1 |
| CUST02406  | Emma Kulkarni        | 2026-07-28    |           143 |         1 |
| CUST02298  | Kunal Iyer           | 2026-07-29    |           142 |         1 |
| CUST02446  | Kabir Chopra         | 2026-07-29    |           142 |         1 |
| CUST02563  | Vihaan Sharma        | 2026-07-29    |           142 |         1 |
| CUST02833  | Vivaan Saxena        | 2026-07-29    |           142 |         1 |
| CUST03457  | Meera Sen            | 2026-07-29    |           142 |         1 |
| CUST03663  | Sara Patel           | 2026-07-29    |           142 |         1 |
| CUST00749  | Kabir Das            | 2026-07-30    |           141 |         1 |
| CUST01254  | Rohan Chopra         | 2026-07-30    |           141 |         1 |
| CUST01491  | Sophia Reddy         | 2026-07-30    |           141 |         1 |
| CUST00129  | Tanvi Iyer           | 2026-07-31    |           140 |         1 |
| CUST00412  | Liam Reddy           | 2026-07-31    |           140 |         1 |
| CUST00560  | Priya Iyer           | 2026-07-31    |           140 |         1 |
| CUST01712  | Rohan Reddy          | 2026-07-31    |           140 |         1 |
| CUST01767  | Karan Chatterjee     | 2026-07-31    |           140 |         1 |
| CUST02090  | Vikram Bose          | 2026-07-31    |           140 |         1 |
| CUST02428  | Liam Nair            | 2026-07-31    |           140 |         1 |
| CUST04744  | Zara Kulkarni        | 2026-07-31    |           140 |         1 |
| CUST02115  | Priya Pillai         | 2026-08-01    |           139 |         1 |
| CUST03034  | Dev Nair             | 2026-08-01    |           139 |         1 |
| CUST03379  | Amit Bansal          | 2026-08-01    |           139 |         1 |
| CUST04743  | Aditya Bansal        | 2026-08-01    |           139 |         1 |
| CUST00522  | Reyansh Patel        | 2026-08-02    |           138 |         1 |
| CUST00863  | Noah Gupta           | 2026-08-02    |           138 |         1 |
| CUST01327  | Riya Reddy           | 2026-08-02    |           138 |         1 |
| CUST01796  | Tanvi Pandey         | 2026-08-02    |           138 |         1 |
| CUST02507  | Liam Tiwari          | 2026-08-02    |           138 |         1 |
| CUST03420  | Siddharth Malhotra   | 2026-08-02    |           138 |         1 |
| CUST03986  | Meera Saxena         | 2026-08-02    |           138 |         1 |
| CUST04131  | Tara Gupta           | 2026-08-02    |           138 |         1 |
| CUST04378  | Sneha Nair           | 2026-08-02    |           138 |         1 |
| CUST04904  | Emma Verma           | 2026-08-02    |           138 |         1 |
| CUST00136  | Vikram Malhotra      | 2026-08-03    |           137 |         1 |
| CUST01314  | Pooja Kapoor         | 2026-08-03    |           137 |         1 |
| CUST01684  | Shruti Iyer          | 2026-08-03    |           137 |         1 |
| CUST02768  | Aditya Rao           | 2026-08-03    |           137 |         1 |
| CUST03684  | Noah Agarwal         | 2026-08-03    |           137 |         1 |
| CUST03876  | Kavya Bhat           | 2026-08-03    |           137 |         1 |
| CUST03958  | Zara Kulkarni        | 2026-08-03    |           137 |         1 |
| CUST01412  | Pari Menon           | 2026-08-04    |           136 |         1 |
| CUST01828  | Pooja Saxena         | 2026-08-04    |           136 |         1 |
| CUST03297  | Sara Rao             | 2026-08-04    |           136 |         1 |
| CUST03815  | Sara Kumar           | 2026-08-04    |           136 |         1 |
| CUST04633  | Liam Verma           | 2026-08-04    |           136 |         1 |
| CUST04994  | Sai Sen              | 2026-08-04    |           136 |         1 |
| CUST00031  | Pooja Rao            | 2026-08-05    |           135 |         1 |
| CUST00391  | Anvi Menon           | 2026-08-05    |           135 |         1 |
| CUST00401  | Neha Bose            | 2026-08-05    |           135 |         1 |
| CUST02202  | Siddharth Desai      | 2026-08-05    |           135 |         1 |
| CUST03569  | Divya Kumar          | 2026-08-05    |           135 |         1 |
| CUST03600  | Pari Desai           | 2026-08-05    |           135 |         1 |
| CUST03669  | Ananya Reddy         | 2026-08-05    |           135 |         1 |
| CUST00632  | Amit Iyer            | 2026-08-06    |           134 |         1 |
| CUST02308  | Ayaan Sharma         | 2026-08-06    |           134 |         1 |
| CUST03122  | Vivaan Mehta         | 2026-08-06    |           134 |         1 |
| CUST03441  | Vivaan Kumar         | 2026-08-06    |           134 |         1 |
| CUST03853  | Amit Kulkarni        | 2026-08-06    |           134 |         1 |
| CUST00390  | Zara Agarwal         | 2026-08-07    |           133 |         1 |
| CUST01082  | Varun Verma          | 2026-08-07    |           133 |         1 |
| CUST01201  | Olivia Saxena        | 2026-08-07    |           133 |         1 |
| CUST02027  | Kabir Sen            | 2026-08-07    |           133 |         1 |
| CUST03938  | Varun Das            | 2026-08-07    |           133 |         1 |
| CUST00050  | Priya Sen            | 2026-08-08    |           132 |         1 |
| CUST00991  | Tanvi Verma          | 2026-08-08    |           132 |         1 |
| CUST01088  | Harsh Verma          | 2026-08-08    |           132 |         1 |
| CUST01378  | Siddharth Rao        | 2026-08-08    |           132 |         1 |
| CUST02059  | Nisha Joshi          | 2026-08-08    |           132 |         1 |
| CUST02772  | Pooja Kapoor         | 2026-08-08    |           132 |         1 |
| CUST02828  | Noah Tiwari          | 2026-08-08    |           132 |         1 |
| CUST01702  | Ishaan Singh         | 2026-08-09    |           131 |         1 |
| CUST01739  | Harsh Menon          | 2026-08-09    |           131 |         1 |
| CUST02192  | Ishaan Joshi         | 2026-08-09    |           131 |         1 |
| CUST03585  | Reyansh Desai        | 2026-08-09    |           131 |         1 |
| CUST04567  | Krishna Mishra       | 2026-08-09    |           131 |         1 |
| CUST00917  | Meera Bose           | 2026-08-10    |           130 |         1 |
| CUST01414  | Noah Bhat            | 2026-08-10    |           130 |         1 |
| CUST01416  | Noah Iyer            | 2026-08-10    |           130 |         1 |
| CUST01730  | Diya Bose            | 2026-08-10    |           130 |         1 |
| CUST04199  | Sophia Bansal        | 2026-08-10    |           130 |         1 |
| CUST00573  | Vihaan Chopra        | 2026-08-11    |           129 |         1 |
| CUST00801  | Maya Verma           | 2026-08-11    |           129 |         1 |
| CUST00896  | Nisha Das            | 2026-08-11    |           129 |         1 |
| CUST02915  | Karan Desai          | 2026-08-11    |           129 |         1 |
| CUST03288  | Amit Gupta           | 2026-08-11    |           129 |         1 |
| CUST03512  | Neha Mehta           | 2026-08-11    |           129 |         1 |
| CUST00639  | Ishaan Sharma        | 2026-08-12    |           128 |         1 |
| CUST03294  | Vihaan Tiwari        | 2026-08-12    |           128 |         1 |
| CUST03304  | Ananya Malhotra      | 2026-08-12    |           128 |         1 |
| CUST03988  | Harsh Bose           | 2026-08-12    |           128 |         1 |
| CUST00139  | Sai Singh            | 2026-08-13    |           127 |         1 |
| CUST00259  | Diya Agarwal         | 2026-08-13    |           127 |         1 |
| CUST00529  | Kunal Pandey         | 2026-08-13    |           127 |         1 |
| CUST01144  | Noah Chopra          | 2026-08-13    |           127 |         1 |
| CUST02715  | Neha Kumar           | 2026-08-13    |           127 |         1 |
| CUST04466  | Meera Verma          | 2026-08-13    |           127 |         1 |
| CUST04528  | Isha Kulkarni        | 2026-08-13    |           127 |         1 |
| CUST04921  | Liam Bhat            | 2026-08-13    |           127 |         1 |
| CUST00330  | Myra Kumar           | 2026-08-14    |           126 |         1 |
| CUST00535  | Kavya Bose           | 2026-08-14    |           126 |         1 |
| CUST01213  | Rohan Sharma         | 2026-08-14    |           126 |         1 |
| CUST02000  | Sai Mishra           | 2026-08-14    |           126 |         1 |
| CUST02388  | Zara Saxena          | 2026-08-14    |           126 |         1 |
| CUST03865  | Kunal Joshi          | 2026-08-14    |           126 |         1 |
| CUST00774  | Krishna Mehta        | 2026-08-15    |           125 |         1 |
| CUST01300  | Reyansh Bhat         | 2026-08-15    |           125 |         1 |
| CUST02399  | Rohan Chatterjee     | 2026-08-15    |           125 |         1 |
| CUST02992  | Saanvi Reddy         | 2026-08-15    |           125 |         1 |
| CUST01046  | Ayaan Rao            | 2026-08-16    |           124 |         1 |
| CUST01061  | Vivaan Chatterjee    | 2026-08-16    |           124 |         1 |
| CUST01245  | Meera Das            | 2026-08-16    |           124 |         1 |
| CUST01811  | Rahul Nair           | 2026-08-16    |           124 |         1 |
| CUST02236  | Emma Malhotra        | 2026-08-16    |           124 |         1 |
| CUST02437  | Reyansh Rao          | 2026-08-16    |           124 |         1 |
| CUST04273  | Ananya Pandey        | 2026-08-16    |           124 |         1 |
| CUST04487  | Amit Malhotra        | 2026-08-16    |           124 |         1 |
| CUST04801  | Sophia Saxena        | 2026-08-16    |           124 |         1 |
| CUST00566  | Divya Chopra         | 2026-08-17    |           123 |         1 |
| CUST01401  | Varun Pillai         | 2026-08-17    |           123 |         1 |
| CUST03910  | Neha Iyer            | 2026-08-17    |           123 |         1 |
| CUST04447  | Rohan Chatterjee     | 2026-08-17    |           123 |         1 |
| CUST04867  | Liam Chopra          | 2026-08-17    |           123 |         1 |
| CUST01130  | Dev Saxena           | 2026-08-18    |           122 |         1 |
| CUST02966  | Nisha Desai          | 2026-08-18    |           122 |         1 |
| CUST03035  | Sai Chopra           | 2026-08-18    |           122 |         1 |
| CUST03061  | Kavya Gupta          | 2026-08-18    |           122 |         1 |
| CUST03142  | Varun Bhat           | 2026-08-18    |           122 |         1 |
| CUST04330  | Sara Nair            | 2026-08-18    |           122 |         1 |
| CUST00067  | Ayaan Bhat           | 2026-08-19    |           121 |         1 |
| CUST00470  | Divya Sharma         | 2026-08-19    |           121 |         1 |
| CUST01616  | Noah Sen             | 2026-08-19    |           121 |         1 |
| CUST01976  | Karan Mishra         | 2026-08-19    |           121 |         1 |
| CUST02500  | Liam Chatterjee      | 2026-08-19    |           121 |         1 |
| CUST02872  | Sara Verma           | 2026-08-19    |           121 |         1 |
| CUST01958  | Dev Kapoor           | 2026-08-20    |           120 |         1 |
| CUST02506  | Myra Verma           | 2026-08-20    |           120 |         1 |
| CUST04912  | Sneha Bose           | 2026-08-20    |           120 |         1 |
| CUST01618  | Aadhya Desai         | 2026-08-21    |           119 |         1 |
| CUST01764  | Liam Mehta           | 2026-08-21    |           119 |         1 |
| CUST01923  | Divya Bansal         | 2026-08-21    |           119 |         1 |
| CUST04085  | Diya Iyer            | 2026-08-21    |           119 |         1 |
| CUST04477  | Nisha Agarwal        | 2026-08-21    |           119 |         1 |
| CUST00346  | Harsh Kulkarni       | 2026-08-22    |           118 |         1 |
| CUST02184  | Myra Kapoor          | 2026-08-22    |           118 |         1 |
| CUST03782  | Tanvi Saxena         | 2026-08-22    |           118 |         1 |
| CUST03992  | Isha Kapoor          | 2026-08-22    |           118 |         1 |
| CUST00033  | Ayaan Rao            | 2026-08-23    |           117 |         1 |
| CUST00054  | Sophia Sharma        | 2026-08-23    |           117 |         1 |
| CUST00264  | Isha Kulkarni        | 2026-08-23    |           117 |         1 |
| CUST01607  | Tanvi Joshi          | 2026-08-23    |           117 |         1 |
| CUST02150  | Aditya Sharma        | 2026-08-23    |           117 |         1 |
| CUST02188  | Riya Bose            | 2026-08-23    |           117 |         1 |
| CUST02611  | Kabir Agarwal        | 2026-08-23    |           117 |         1 |
| CUST02972  | Riya Desai           | 2026-08-23    |           117 |         1 |
| CUST03458  | Karan Verma          | 2026-08-23    |           117 |         1 |
| CUST03808  | Sai Malhotra         | 2026-08-23    |           117 |         1 |
| CUST00554  | Nisha Malhotra       | 2026-08-24    |           116 |         1 |
| CUST00733  | Ayaan Sharma         | 2026-08-24    |           116 |         1 |
| CUST02498  | Aarav Bose           | 2026-08-24    |           116 |         1 |
| CUST03714  | Anvi Desai           | 2026-08-24    |           116 |         1 |
| CUST04040  | Aarav Menon          | 2026-08-24    |           116 |         1 |
| CUST04206  | Sneha Bhat           | 2026-08-24    |           116 |         1 |
| CUST01571  | Tanvi Saxena         | 2026-08-25    |           115 |         1 |
| CUST01596  | Riya Pillai          | 2026-08-25    |           115 |         1 |
| CUST03878  | Vivaan Bose          | 2026-08-25    |           115 |         1 |
| CUST00163  | Kabir Singh          | 2026-08-26    |           114 |         1 |
| CUST01181  | Olivia Nair          | 2026-08-26    |           114 |         1 |
| CUST02366  | Siddharth Pandey     | 2026-08-26    |           114 |         1 |
| CUST03450  | Noah Rao             | 2026-08-26    |           114 |         1 |
| CUST04612  | Priya Kumar          | 2026-08-26    |           114 |         1 |
| CUST04682  | Sara Pillai          | 2026-08-26    |           114 |         1 |
| CUST00336  | Liam Chopra          | 2026-08-27    |           113 |         1 |
| CUST00918  | Sneha Kapoor         | 2026-08-27    |           113 |         1 |
| CUST04815  | Pari Bose            | 2026-08-27    |           113 |         1 |
| CUST00246  | Vihaan Iyer          | 2026-08-28    |           112 |         1 |
| CUST00599  | Ananya Kapoor        | 2026-08-28    |           112 |         1 |
| CUST01762  | Pooja Desai          | 2026-08-28    |           112 |         1 |
| CUST02170  | Divya Singh          | 2026-08-28    |           112 |         1 |
| CUST04398  | Ishaan Bhat          | 2026-08-28    |           112 |         1 |
| CUST00098  | Pooja Bhat           | 2026-08-29    |           111 |         1 |
| CUST00610  | Aadhya Sen           | 2026-08-29    |           111 |         1 |
| CUST01315  | Sneha Kapoor         | 2026-08-29    |           111 |         1 |
| CUST01623  | Sai Chatterjee       | 2026-08-29    |           111 |         1 |
| CUST01706  | Sai Bhat             | 2026-08-29    |           111 |         1 |
| CUST02089  | Sara Mehta           | 2026-08-29    |           111 |         1 |
| CUST02226  | Diya Chopra          | 2026-08-29    |           111 |         1 |
| CUST02629  | Pooja Rao            | 2026-08-29    |           111 |         1 |
| CUST02652  | Divya Chopra         | 2026-08-29    |           111 |         1 |
| CUST04865  | Zara Chopra          | 2026-08-29    |           111 |         1 |
| CUST00283  | Arjun Reddy          | 2026-08-30    |           110 |         1 |
| CUST00614  | Isha Mehta           | 2026-08-30    |           110 |         1 |
| CUST01178  | Olivia Bhat          | 2026-08-30    |           110 |         1 |
| CUST01307  | Reyansh Menon        | 2026-08-30    |           110 |         1 |
| CUST01332  | Meera Sharma         | 2026-08-30    |           110 |         1 |
| CUST02368  | Liam Singh           | 2026-08-30    |           110 |         1 |
| CUST02477  | Kunal Bose           | 2026-08-30    |           110 |         1 |
| CUST03521  | Ayaan Pillai         | 2026-08-30    |           110 |         1 |
| CUST03960  | Priya Mehta          | 2026-08-30    |           110 |         1 |
| CUST04003  | Vihaan Reddy         | 2026-08-30    |           110 |         1 |
| CUST00563  | Vihaan Rao           | 2026-08-31    |           109 |         1 |
| CUST01352  | Shruti Mehta         | 2026-08-31    |           109 |         1 |
| CUST01747  | Vivaan Joshi         | 2026-08-31    |           109 |         1 |
| CUST02129  | Riya Iyer            | 2026-08-31    |           109 |         1 |
| CUST02474  | Liam Nair            | 2026-08-31    |           109 |         1 |
| CUST02492  | Vikram Bose          | 2026-08-31    |           109 |         1 |
| CUST04016  | Saanvi Kumar         | 2026-08-31    |           109 |         1 |
| CUST00418  | Amit Kulkarni        | 2026-09-01    |           108 |         1 |
| CUST02676  | Vikram Malhotra      | 2026-09-01    |           108 |         1 |
| CUST03113  | Rohan Mehta          | 2026-09-01    |           108 |         1 |
| CUST03854  | Vihaan Joshi         | 2026-09-01    |           108 |         1 |
| CUST04198  | Varun Sen            | 2026-09-01    |           108 |         1 |
| CUST04373  | Anvi Saxena          | 2026-09-01    |           108 |         1 |
| CUST00475  | Amit Reddy           | 2026-09-02    |           107 |         1 |
| CUST00748  | Siddharth Pillai     | 2026-09-02    |           107 |         1 |
| CUST00891  | Karan Gupta          | 2026-09-02    |           107 |         1 |
| CUST01285  | Pari Reddy           | 2026-09-02    |           107 |         1 |
| CUST01450  | Olivia Saxena        | 2026-09-02    |           107 |         1 |
| CUST02798  | Aditya Menon         | 2026-09-02    |           107 |         1 |
| CUST03817  | Nikhil Saxena        | 2026-09-02    |           107 |         1 |
| CUST00105  | Rahul Saxena         | 2026-09-03    |           106 |         1 |
| CUST00119  | Aditya Kumar         | 2026-09-03    |           106 |         1 |
| CUST00622  | Vivaan Desai         | 2026-09-03    |           106 |         1 |
| CUST00684  | Krishna Joshi        | 2026-09-03    |           106 |         1 |
| CUST01963  | Saanvi Malhotra      | 2026-09-03    |           106 |         1 |
| CUST01990  | Pari Kapoor          | 2026-09-03    |           106 |         1 |
| CUST02438  | Reyansh Sen          | 2026-09-03    |           106 |         1 |
| CUST02701  | Sophia Pillai        | 2026-09-03    |           106 |         1 |
| CUST02979  | Ishaan Bansal        | 2026-09-03    |           106 |         1 |
| CUST03027  | Reyansh Bose         | 2026-09-03    |           106 |         1 |
| CUST03037  | Sneha Desai          | 2026-09-03    |           106 |         1 |
| CUST04406  | Sara Malhotra        | 2026-09-03    |           106 |         1 |
| CUST00716  | Isha Chopra          | 2026-09-04    |           105 |         1 |
| CUST00737  | Zara Nair            | 2026-09-04    |           105 |         1 |
| CUST00827  | Aditya Das           | 2026-09-04    |           105 |         1 |
| CUST01247  | Neha Chopra          | 2026-09-04    |           105 |         1 |
| CUST02021  | Emma Verma           | 2026-09-04    |           105 |         1 |
| CUST03259  | Kabir Bhat           | 2026-09-04    |           105 |         1 |
| CUST03404  | Saanvi Joshi         | 2026-09-04    |           105 |         1 |
| CUST03574  | Reyansh Malhotra     | 2026-09-04    |           105 |         1 |
| CUST03944  | Zara Saxena          | 2026-09-04    |           105 |         1 |
| CUST00302  | Amit Kulkarni        | 2026-09-05    |           104 |         1 |
| CUST00600  | Meera Bhat           | 2026-09-05    |           104 |         1 |
| CUST00975  | Nisha Gupta          | 2026-09-05    |           104 |         1 |
| CUST02022  | Tanvi Patel          | 2026-09-05    |           104 |         1 |
| CUST04491  | Aarav Gupta          | 2026-09-05    |           104 |         1 |
| CUST00027  | Karan Pandey         | 2026-09-06    |           103 |         1 |
| CUST00284  | Meera Bansal         | 2026-09-06    |           103 |         1 |
| CUST00562  | Pooja Malhotra       | 2026-09-06    |           103 |         1 |
| CUST00571  | Arjun Iyer           | 2026-09-06    |           103 |         1 |
| CUST00811  | Zara Chatterjee      | 2026-09-06    |           103 |         1 |
| CUST00971  | Olivia Kulkarni      | 2026-09-06    |           103 |         1 |
| CUST01540  | Pooja Kumar          | 2026-09-06    |           103 |         1 |
| CUST03269  | Vihaan Mehta         | 2026-09-06    |           103 |         1 |
| CUST04771  | Siddharth Desai      | 2026-09-06    |           103 |         1 |
| CUST01264  | Krishna Patel        | 2026-09-07    |           102 |         1 |
| CUST01395  | Ayaan Gupta          | 2026-09-07    |           102 |         1 |
| CUST01433  | Siddharth Desai      | 2026-09-07    |           102 |         1 |
| CUST01472  | Shruti Pandey        | 2026-09-07    |           102 |         1 |
| CUST03068  | Aarav Rao            | 2026-09-07    |           102 |         1 |
| CUST03133  | Saanvi Bansal        | 2026-09-07    |           102 |         1 |
| CUST03579  | Diya Malhotra        | 2026-09-07    |           102 |         1 |
| CUST03589  | Tara Pandey          | 2026-09-07    |           102 |         1 |
| CUST03889  | Anvi Chatterjee      | 2026-09-07    |           102 |         1 |
| CUST00160  | Kunal Mishra         | 2026-09-08    |           101 |         1 |
| CUST00578  | Aadhya Iyer          | 2026-09-08    |           101 |         1 |
| CUST00840  | Siddharth Agarwal    | 2026-09-08    |           101 |         1 |
| CUST01282  | Anvi Rao             | 2026-09-08    |           101 |         1 |
| CUST01359  | Saanvi Kumar         | 2026-09-08    |           101 |         1 |
| CUST02378  | Sai Reddy            | 2026-09-08    |           101 |         1 |
| CUST02852  | Reyansh Menon        | 2026-09-08    |           101 |         1 |
| CUST03537  | Varun Patel          | 2026-09-08    |           101 |         1 |
| CUST01932  | Meera Mishra         | 2026-09-09    |           100 |         1 |
| CUST02823  | Rohan Sen            | 2026-09-09    |           100 |         1 |
| CUST03233  | Maya Desai           | 2026-09-09    |           100 |         1 |
| CUST04695  | Sneha Gupta          | 2026-09-09    |           100 |         1 |
| CUST04901  | Aadhya Sharma        | 2026-09-09    |           100 |         1 |
| CUST04938  | Diya Kumar           | 2026-09-09    |           100 |         1 |
| CUST02330  | Sneha Bose           | 2026-09-10    |            99 |         1 |
| CUST02911  | Rohan Bhat           | 2026-09-10    |            99 |         1 |
| CUST02953  | Kavya Bansal         | 2026-09-10    |            99 |         1 |
| CUST04229  | Diya Bansal          | 2026-09-10    |            99 |         1 |
| CUST01514  | Vikram Mehta         | 2026-09-11    |            98 |         1 |
| CUST02275  | Emma Rao             | 2026-09-11    |            98 |         1 |
| CUST03954  | Pari Das             | 2026-09-11    |            98 |         1 |
| CUST04125  | Anvi Kapoor          | 2026-09-11    |            98 |         1 |
| CUST04223  | Aadhya Singh         | 2026-09-11    |            98 |         1 |
| CUST04465  | Vihaan Mishra        | 2026-09-11    |            98 |         1 |
| CUST02784  | Isha Das             | 2026-09-12    |            97 |         1 |
| CUST03758  | Vikram Pillai        | 2026-09-12    |            97 |         1 |
| CUST04135  | Varun Malhotra       | 2026-09-12    |            97 |         1 |
| CUST04506  | Karan Kulkarni       | 2026-09-12    |            97 |         1 |
| CUST01325  | Harsh Joshi          | 2026-09-13    |            96 |         1 |
| CUST03116  | Tara Iyer            | 2026-09-13    |            96 |         1 |
| CUST04807  | Saanvi Sharma        | 2026-09-13    |            96 |         1 |
| CUST00802  | Olivia Sharma        | 2026-09-14    |            95 |         1 |
| CUST02660  | Maya Joshi           | 2026-09-14    |            95 |         1 |
| CUST03570  | Noah Pandey          | 2026-09-14    |            95 |         1 |
| CUST04060  | Emma Verma           | 2026-09-14    |            95 |         1 |
| CUST04685  | Meera Pandey         | 2026-09-14    |            95 |         1 |
| CUST00591  | Krishna Malhotra     | 2026-09-15    |            94 |         1 |
| CUST00812  | Vikram Nair          | 2026-09-15    |            94 |         1 |
| CUST00996  | Kavya Reddy          | 2026-09-15    |            94 |         1 |
| CUST04808  | Priya Joshi          | 2026-09-15    |            94 |         1 |
| CUST00807  | Shruti Kumar         | 2026-09-16    |            93 |         1 |
| CUST01517  | Neha Chatterjee      | 2026-09-16    |            93 |         1 |
| CUST02151  | Shruti Bose          | 2026-09-16    |            93 |         1 |
| CUST02486  | Dev Singh            | 2026-09-16    |            93 |         1 |
| CUST03368  | Nisha Pillai         | 2026-09-16    |            93 |         1 |
| CUST00354  | Diya Kapoor          | 2026-09-17    |            92 |         1 |
| CUST00534  | Myra Kulkarni        | 2026-09-17    |            92 |         1 |
| CUST01441  | Rohan Verma          | 2026-09-17    |            92 |         1 |
| CUST01717  | Ananya Bansal        | 2026-09-17    |            92 |         1 |
| CUST04039  | Divya Mehta          | 2026-09-17    |            92 |         1 |
| CUST04394  | Ishaan Malhotra      | 2026-09-17    |            92 |         1 |
| CUST04760  | Krishna Rao          | 2026-09-17    |            92 |         1 |
| CUST02261  | Sophia Verma         | 2026-09-18    |            91 |         1 |
| CUST02295  | Noah Mishra          | 2026-09-18    |            91 |         1 |
| CUST02511  | Aditya Kumar         | 2026-09-18    |            91 |         1 |
| CUST03207  | Sneha Kulkarni       | 2026-09-18    |            91 |         1 |
| CUST03548  | Vikram Pandey        | 2026-09-18    |            91 |         1 |
| CUST04454  | Rohan Rao            | 2026-09-18    |            91 |         1 |
| CUST04459  | Aadhya Saxena        | 2026-09-18    |            91 |         1 |
| CUST00511  | Myra Sen             | 2026-09-19    |            90 |         1 |
| CUST00706  | Vikram Pandey        | 2026-09-19    |            90 |         1 |
| CUST01827  | Aditya Bhat          | 2026-09-19    |            90 |         1 |
| CUST02067  | Zara Saxena          | 2026-09-19    |            90 |         1 |
| CUST03972  | Aadhya Mehta         | 2026-09-19    |            90 |         1 |
| CUST04407  | Nikhil Saxena        | 2026-09-19    |            90 |         1 |
| CUST04596  | Meera Iyer           | 2026-09-19    |            90 |         1 |
| CUST00672  | Amit Desai           | 2026-09-20    |            89 |         1 |
| CUST00941  | Diya Joshi           | 2026-09-20    |            89 |         1 |
| CUST01185  | Emma Chatterjee      | 2026-09-20    |            89 |         1 |
| CUST03497  | Sophia Pillai        | 2026-09-20    |            89 |         1 |
| CUST03580  | Kunal Desai          | 2026-09-20    |            89 |         1 |
| CUST04220  | Maya Patel           | 2026-09-20    |            89 |         1 |
| CUST04766  | Reyansh Pillai       | 2026-09-20    |            89 |         1 |
| CUST00183  | Aditya Kumar         | 2026-09-21    |            88 |         1 |
| CUST00199  | Emma Pandey          | 2026-09-21    |            88 |         1 |
| CUST01123  | Liam Mishra          | 2026-09-21    |            88 |         1 |
| CUST01617  | Diya Kumar           | 2026-09-21    |            88 |         1 |
| CUST03568  | Sai Desai            | 2026-09-21    |            88 |         1 |
| CUST03617  | Olivia Menon         | 2026-09-21    |            88 |         1 |
| CUST03905  | Saanvi Gupta         | 2026-09-21    |            88 |         1 |
| CUST03914  | Priya Malhotra       | 2026-09-21    |            88 |         1 |
| CUST04015  | Sara Menon           | 2026-09-21    |            88 |         1 |
| CUST04031  | Tara Malhotra        | 2026-09-21    |            88 |         1 |
| CUST04372  | Neha Mishra          | 2026-09-21    |            88 |         1 |
| CUST04819  | Vihaan Malhotra      | 2026-09-21    |            88 |         1 |
| CUST00097  | Sai Pandey           | 2026-09-22    |            87 |         1 |
| CUST00915  | Sophia Desai         | 2026-09-22    |            87 |         1 |
| CUST01116  | Sophia Mehta         | 2026-09-22    |            87 |         1 |
| CUST01129  | Reyansh Bhat         | 2026-09-22    |            87 |         1 |
| CUST01711  | Olivia Bose          | 2026-09-22    |            87 |         1 |
| CUST02224  | Dev Iyer             | 2026-09-22    |            87 |         1 |
| CUST02412  | Dev Patel            | 2026-09-22    |            87 |         1 |
| CUST04270  | Ananya Bose          | 2026-09-22    |            87 |         1 |
| CUST00108  | Sai Mehta            | 2026-09-23    |            86 |         1 |
| CUST00461  | Pari Nair            | 2026-09-23    |            86 |         1 |
| CUST00703  | Myra Bansal          | 2026-09-23    |            86 |         1 |
| CUST01039  | Karan Chatterjee     | 2026-09-23    |            86 |         1 |
| CUST01824  | Emma Kapoor          | 2026-09-23    |            86 |         1 |
| CUST02014  | Rohan Menon          | 2026-09-23    |            86 |         1 |
| CUST04355  | Ishaan Bansal        | 2026-09-23    |            86 |         1 |
| CUST04460  | Shruti Reddy         | 2026-09-23    |            86 |         1 |
| CUST04493  | Pooja Singh          | 2026-09-23    |            86 |         1 |
| CUST04683  | Varun Singh          | 2026-09-23    |            86 |         1 |
| CUST00389  | Tanvi Kulkarni       | 2026-09-24    |            85 |         1 |
| CUST01848  | Harsh Iyer           | 2026-09-24    |            85 |         1 |
| CUST01949  | Maya Kumar           | 2026-09-24    |            85 |         1 |
| CUST02454  | Priya Mishra         | 2026-09-24    |            85 |         1 |
| CUST03159  | Aditya Sen           | 2026-09-24    |            85 |         1 |
| CUST03465  | Vivaan Sharma        | 2026-09-24    |            85 |         1 |
| CUST04105  | Amit Sen             | 2026-09-24    |            85 |         1 |
| CUST04632  | Nikhil Kumar         | 2026-09-24    |            85 |         1 |
| CUST00089  | Neha Gupta           | 2026-09-25    |            84 |         1 |
| CUST00403  | Ishaan Singh         | 2026-09-25    |            84 |         1 |
| CUST00532  | Vikram Sen           | 2026-09-25    |            84 |         1 |
| CUST00988  | Sai Chopra           | 2026-09-25    |            84 |         1 |
| CUST01417  | Sara Kulkarni        | 2026-09-25    |            84 |         1 |
| CUST03155  | Sneha Bansal         | 2026-09-25    |            84 |         1 |
| CUST03310  | Vikram Sharma        | 2026-09-25    |            84 |         1 |
| CUST03676  | Rohan Pillai         | 2026-09-25    |            84 |         1 |
| CUST04230  | Nisha Agarwal        | 2026-09-25    |            84 |         1 |
| CUST00220  | Krishna Malhotra     | 2026-09-26    |            83 |         1 |
| CUST00568  | Ananya Mehta         | 2026-09-26    |            83 |         1 |
| CUST00974  | Tanvi Malhotra       | 2026-09-26    |            83 |         1 |
| CUST01044  | Maya Bose            | 2026-09-26    |            83 |         1 |
| CUST01881  | Sophia Gupta         | 2026-09-26    |            83 |         1 |
| CUST04565  | Shruti Das           | 2026-09-26    |            83 |         1 |
| CUST00960  | Saanvi Kulkarni      | 2026-09-27    |            82 |         1 |
| CUST02073  | Saanvi Verma         | 2026-09-27    |            82 |         1 |
| CUST02239  | Nisha Kapoor         | 2026-09-27    |            82 |         1 |
| CUST02249  | Aadhya Patel         | 2026-09-27    |            82 |         1 |
| CUST02332  | Sophia Chopra        | 2026-09-27    |            82 |         1 |
| CUST02489  | Meera Saxena         | 2026-09-27    |            82 |         1 |
| CUST02649  | Anvi Das             | 2026-09-27    |            82 |         1 |
| CUST02679  | Olivia Menon         | 2026-09-27    |            82 |         1 |
| CUST02977  | Kavya Das            | 2026-09-27    |            82 |         1 |
| CUST04555  | Harsh Pandey         | 2026-09-27    |            82 |         1 |
| CUST00121  | Myra Mishra          | 2026-09-28    |            81 |         1 |
| CUST00240  | Pari Menon           | 2026-09-28    |            81 |         1 |
| CUST00329  | Liam Saxena          | 2026-09-28    |            81 |         1 |
| CUST00596  | Arjun Saxena         | 2026-09-28    |            81 |         1 |
| CUST02016  | Shruti Patel         | 2026-09-28    |            81 |         1 |
| CUST02173  | Meera Joshi          | 2026-09-28    |            81 |         1 |
| CUST02785  | Kabir Verma          | 2026-09-28    |            81 |         1 |
| CUST02904  | Olivia Bose          | 2026-09-28    |            81 |         1 |
| CUST03449  | Liam Menon           | 2026-09-28    |            81 |         1 |
| CUST04055  | Aadhya Pillai        | 2026-09-28    |            81 |         1 |
| CUST04903  | Kunal Mehta          | 2026-09-28    |            81 |         1 |
| CUST00503  | Dev Desai            | 2026-09-29    |            80 |         1 |
| CUST01370  | Vivaan Iyer          | 2026-09-29    |            80 |         1 |
| CUST04079  | Vihaan Desai         | 2026-09-29    |            80 |         1 |
| CUST04156  | Kavya Nair           | 2026-09-29    |            80 |         1 |
| CUST04584  | Siddharth Bhat       | 2026-09-29    |            80 |         1 |
| CUST04656  | Sophia Gupta         | 2026-09-29    |            80 |         1 |
| CUST04842  | Arjun Chopra         | 2026-09-29    |            80 |         1 |
| CUST01200  | Tara Chatterjee      | 2026-09-30    |            79 |         1 |
| CUST03169  | Neha Singh           | 2026-09-30    |            79 |         1 |
| CUST00781  | Amit Kulkarni        | 2026-10-02    |            77 |         1 |
| CUST01380  | Nisha Bose           | 2026-10-02    |            77 |         1 |
| CUST01492  | Myra Patel           | 2026-10-02    |            77 |         1 |
| CUST01703  | Anvi Menon           | 2026-10-02    |            77 |         1 |
| CUST01707  | Krishna Kulkarni     | 2026-10-02    |            77 |         1 |
| CUST01861  | Saanvi Rao           | 2026-10-02    |            77 |         1 |
| CUST02282  | Nikhil Bose          | 2026-10-02    |            77 |         1 |
| CUST02552  | Rahul Bhat           | 2026-10-02    |            77 |         1 |
| CUST03226  | Zara Kumar           | 2026-10-02    |            77 |         1 |
| CUST03524  | Tanvi Malhotra       | 2026-10-02    |            77 |         1 |
| CUST03820  | Dev Pandey           | 2026-10-02    |            77 |         1 |
| CUST04189  | Anvi Singh           | 2026-10-02    |            77 |         1 |
| CUST04463  | Emma Gupta           | 2026-10-02    |            77 |         1 |
| CUST04855  | Sneha Agarwal        | 2026-10-02    |            77 |         1 |
| CUST00513  | Ayaan Kumar          | 2026-10-03    |            76 |         1 |
| CUST01443  | Pari Reddy           | 2026-10-03    |            76 |         1 |
| CUST02849  | Rohan Sen            | 2026-10-03    |            76 |         1 |
| CUST00247  | Sophia Bansal        | 2026-10-04    |            75 |         0 |
| CUST00399  | Siddharth Sharma     | 2026-10-04    |            75 |         1 |
| CUST01058  | Shruti Kapoor        | 2026-10-04    |            75 |         1 |
| CUST01665  | Sai Rao              | 2026-10-04    |            75 |         0 |
| CUST01781  | Rohan Mehta          | 2026-10-04    |            75 |         0 |
| CUST02108  | Myra Chopra          | 2026-10-04    |            75 |         1 |
| CUST02260  | Neha Kulkarni        | 2026-10-04    |            75 |         1 |
| CUST02369  | Vihaan Patel         | 2026-10-04    |            75 |         0 |
| CUST02580  | Dev Mishra           | 2026-10-04    |            75 |         0 |
| CUST03241  | Dev Pillai           | 2026-10-04    |            75 |         0 |
| CUST04049  | Amit Chopra          | 2026-10-04    |            75 |         1 |
| CUST04830  | Varun Nair           | 2026-10-04    |            75 |         0 |
| CUST00285  | Siddharth Joshi      | 2026-10-05    |            74 |         1 |
| CUST00617  | Divya Sharma         | 2026-10-05    |            74 |         0 |
| CUST00883  | Sara Patel           | 2026-10-05    |            74 |         0 |
| CUST00890  | Ishaan Saxena        | 2026-10-05    |            74 |         1 |
| CUST01010  | Varun Iyer           | 2026-10-05    |            74 |         1 |
| CUST01978  | Nisha Kulkarni       | 2026-10-05    |            74 |         1 |
| CUST02541  | Vikram Chopra        | 2026-10-05    |            74 |         0 |
| CUST02993  | Kunal Sen            | 2026-10-05    |            74 |         0 |
| CUST03494  | Siddharth Desai      | 2026-10-05    |            74 |         1 |
| CUST03527  | Amit Menon           | 2026-10-05    |            74 |         1 |
| CUST03582  | Saanvi Bose          | 2026-10-05    |            74 |         0 |
| CUST04068  | Anvi Bhat            | 2026-10-05    |            74 |         0 |
| CUST04715  | Aarav Patel          | 2026-10-05    |            74 |         0 |
| CUST00349  | Siddharth Sen        | 2026-10-06    |            73 |         1 |
| CUST00925  | Nikhil Bansal        | 2026-10-06    |            73 |         1 |
| CUST01255  | Amit Bose            | 2026-10-06    |            73 |         1 |
| CUST01725  | Arjun Patel          | 2026-10-06    |            73 |         1 |
| CUST01993  | Ishaan Verma         | 2026-10-06    |            73 |         0 |
| CUST02605  | Vivaan Tiwari        | 2026-10-06    |            73 |         0 |
| CUST02968  | Harsh Agarwal        | 2026-10-06    |            73 |         0 |
| CUST03451  | Kunal Menon          | 2026-10-06    |            73 |         0 |
| CUST03741  | Saanvi Nair          | 2026-10-06    |            73 |         0 |
| CUST03908  | Karan Iyer           | 2026-10-06    |            73 |         0 |
| CUST03946  | Aadhya Singh         | 2026-10-06    |            73 |         1 |
| CUST04215  | Pari Kulkarni        | 2026-10-06    |            73 |         1 |
| CUST04443  | Dev Menon            | 2026-10-06    |            73 |         0 |
| CUST04523  | Shruti Chopra        | 2026-10-06    |            73 |         1 |
| CUST04566  | Divya Mishra         | 2026-10-06    |            73 |         0 |
| CUST04680  | Pari Joshi           | 2026-10-06    |            73 |         1 |
| CUST00242  | Kunal Sharma         | 2026-10-07    |            72 |         0 |
| CUST00266  | Harsh Nair           | 2026-10-07    |            72 |         1 |
| CUST00608  | Rohan Nair           | 2026-10-07    |            72 |         0 |
| CUST01228  | Varun Sharma         | 2026-10-07    |            72 |         0 |
| CUST01317  | Priya Sen            | 2026-10-07    |            72 |         1 |
| CUST01339  | Aadhya Kulkarni      | 2026-10-07    |            72 |         1 |
| CUST01538  | Ishaan Iyer          | 2026-10-07    |            72 |         1 |
| CUST01559  | Myra Mehta           | 2026-10-07    |            72 |         0 |
| CUST02122  | Vihaan Gupta         | 2026-10-07    |            72 |         1 |
| CUST02497  | Divya Kumar          | 2026-10-07    |            72 |         1 |
| CUST02559  | Liam Chopra          | 2026-10-07    |            72 |         1 |
| CUST02814  | Harsh Sen            | 2026-10-07    |            72 |         0 |
| CUST03222  | Pari Kumar           | 2026-10-07    |            72 |         0 |
| CUST03258  | Tanvi Sen            | 2026-10-07    |            72 |         0 |
| CUST03298  | Isha Sen             | 2026-10-07    |            72 |         0 |
| CUST03374  | Shruti Rao           | 2026-10-07    |            72 |         1 |
| CUST03532  | Zara Sharma          | 2026-10-07    |            72 |         1 |
| CUST03718  | Karan Kumar          | 2026-10-07    |            72 |         1 |
| CUST03804  | Pooja Kumar          | 2026-10-07    |            72 |         1 |
| CUST03881  | Noah Pillai          | 2026-10-07    |            72 |         1 |
| CUST03928  | Amit Mehta           | 2026-10-07    |            72 |         0 |
| CUST04430  | Priya Mehta          | 2026-10-07    |            72 |         0 |
| CUST04539  | Sara Kumar           | 2026-10-07    |            72 |         0 |
| CUST04595  | Harsh Pillai         | 2026-10-07    |            72 |         1 |
| CUST00254  | Riya Kumar           | 2026-10-08    |            71 |         0 |
| CUST00718  | Aadhya Chopra        | 2026-10-08    |            71 |         1 |
| CUST00759  | Ananya Joshi         | 2026-10-08    |            71 |         1 |
| CUST01043  | Ayaan Pandey         | 2026-10-08    |            71 |         0 |
| CUST01054  | Karan Saxena         | 2026-10-08    |            71 |         1 |
| CUST01154  | Aadhya Verma         | 2026-10-08    |            71 |         0 |
| CUST02510  | Kavya Bansal         | 2026-10-08    |            71 |         0 |
| CUST02578  | Sara Sen             | 2026-10-08    |            71 |         0 |
| CUST03119  | Dev Patel            | 2026-10-08    |            71 |         0 |
| CUST03236  | Rahul Kulkarni       | 2026-10-08    |            71 |         0 |
| CUST03274  | Tanvi Kulkarni       | 2026-10-08    |            71 |         1 |
| CUST03293  | Maya Bhat            | 2026-10-08    |            71 |         0 |
| CUST03455  | Olivia Mishra        | 2026-10-08    |            71 |         1 |
| CUST03735  | Meera Singh          | 2026-10-08    |            71 |         1 |
| CUST03747  | Zara Bhat            | 2026-10-08    |            71 |         1 |
| CUST04030  | Maya Kumar           | 2026-10-08    |            71 |         1 |
| CUST04571  | Arjun Desai          | 2026-10-08    |            71 |         1 |
| CUST04693  | Rahul Saxena         | 2026-10-08    |            71 |         1 |
| CUST04704  | Aditya Chatterjee    | 2026-10-08    |            71 |         0 |
| CUST00431  | Karan Menon          | 2026-10-09    |            70 |         0 |
| CUST00613  | Karan Das            | 2026-10-09    |            70 |         0 |
| CUST00624  | Harsh Chopra         | 2026-10-09    |            70 |         0 |
| CUST00873  | Dev Reddy            | 2026-10-09    |            70 |         0 |
| CUST01609  | Karan Joshi          | 2026-10-09    |            70 |         0 |
| CUST01620  | Kavya Malhotra       | 2026-10-09    |            70 |         1 |
| CUST01654  | Nisha Pillai         | 2026-10-09    |            70 |         1 |
| CUST02271  | Olivia Patel         | 2026-10-09    |            70 |         0 |
| CUST02397  | Pooja Pandey         | 2026-10-09    |            70 |         1 |
| CUST03680  | Dev Kapoor           | 2026-10-09    |            70 |         1 |
| CUST00347  | Noah Sen             | 2026-10-10    |            69 |         1 |
| CUST01899  | Anvi Tiwari          | 2026-10-10    |            69 |         1 |
| CUST02180  | Neha Desai           | 2026-10-10    |            69 |         1 |
| CUST02357  | Saanvi Saxena        | 2026-10-10    |            69 |         1 |
| CUST02873  | Ayaan Malhotra       | 2026-10-10    |            69 |         1 |
| CUST03150  | Aadhya Kulkarni      | 2026-10-10    |            69 |         1 |
| CUST03219  | Aarav Sharma         | 2026-10-10    |            69 |         0 |
| CUST03280  | Vivaan Mehta         | 2026-10-10    |            69 |         0 |
| CUST03874  | Siddharth Bose       | 2026-10-10    |            69 |         1 |
| CUST00104  | Varun Sharma         | 2026-10-11    |            68 |         0 |
| CUST00348  | Harsh Desai          | 2026-10-11    |            68 |         0 |
| CUST00913  | Ayaan Bansal         | 2026-10-11    |            68 |         1 |
| CUST01341  | Nikhil Gupta         | 2026-10-11    |            68 |         1 |
| CUST01418  | Nikhil Saxena        | 2026-10-11    |            68 |         1 |
| CUST02714  | Arjun Joshi          | 2026-10-11    |            68 |         1 |
| CUST02950  | Ayaan Tiwari         | 2026-10-11    |            68 |         0 |
| CUST03216  | Aarav Pillai         | 2026-10-11    |            68 |         1 |
| CUST03344  | Dev Chopra           | 2026-10-11    |            68 |         0 |
| CUST03476  | Kunal Das            | 2026-10-11    |            68 |         0 |
| CUST03564  | Sneha Joshi          | 2026-10-11    |            68 |         0 |
| CUST03935  | Reyansh Bhat         | 2026-10-11    |            68 |         0 |
| CUST03966  | Aadhya Bose          | 2026-10-11    |            68 |         1 |
| CUST04276  | Kabir Mehta          | 2026-10-11    |            68 |         0 |
| CUST04335  | Meera Agarwal        | 2026-10-11    |            68 |         0 |
| CUST04497  | Arjun Chatterjee     | 2026-10-11    |            68 |         0 |
| CUST04971  | Sneha Nair           | 2026-10-11    |            68 |         0 |
| CUST00021  | Zara Saxena          | 2026-10-12    |            67 |         0 |
| CUST00414  | Myra Kapoor          | 2026-10-12    |            67 |         0 |
| CUST00508  | Vikram Rao           | 2026-10-12    |            67 |         0 |
| CUST00968  | Noah Reddy           | 2026-10-12    |            67 |         1 |
| CUST01176  | Aarav Nair           | 2026-10-12    |            67 |         0 |
| CUST01913  | Tanvi Sharma         | 2026-10-12    |            67 |         1 |
| CUST02029  | Varun Chatterjee     | 2026-10-12    |            67 |         1 |
| CUST02144  | Nisha Rao            | 2026-10-12    |            67 |         1 |
| CUST03492  | Rohan Mehta          | 2026-10-12    |            67 |         1 |
| CUST03644  | Sneha Pillai         | 2026-10-12    |            67 |         0 |
| CUST03818  | Aarav Reddy          | 2026-10-12    |            67 |         0 |
| CUST04187  | Aarav Kumar          | 2026-10-12    |            67 |         0 |
| CUST04445  | Tara Pillai          | 2026-10-12    |            67 |         0 |
| CUST04834  | Kavya Das            | 2026-10-12    |            67 |         0 |
| CUST00127  | Vivaan Agarwal       | 2026-10-13    |            66 |         0 |
| CUST01212  | Ayaan Das            | 2026-10-13    |            66 |         1 |
| CUST01432  | Varun Reddy          | 2026-10-13    |            66 |         0 |
| CUST01459  | Pari Kapoor          | 2026-10-13    |            66 |         0 |
| CUST01686  | Harsh Gupta          | 2026-10-13    |            66 |         1 |
| CUST01825  | Rohan Chatterjee     | 2026-10-13    |            66 |         1 |
| CUST02159  | Neha Kapoor          | 2026-10-13    |            66 |         1 |
| CUST02279  | Vivaan Menon         | 2026-10-13    |            66 |         1 |
| CUST02285  | Diya Menon           | 2026-10-13    |            66 |         0 |
| CUST02862  | Vikram Iyer          | 2026-10-13    |            66 |         0 |
| CUST02932  | Maya Desai           | 2026-10-13    |            66 |         1 |
| CUST02939  | Divya Patel          | 2026-10-13    |            66 |         0 |
| CUST03186  | Zara Pillai          | 2026-10-13    |            66 |         0 |
| CUST03653  | Ishaan Nair          | 2026-10-13    |            66 |         1 |
| CUST03694  | Sai Bhat             | 2026-10-13    |            66 |         1 |
| CUST04397  | Amit Chopra          | 2026-10-13    |            66 |         0 |
| CUST04644  | Sophia Bhat          | 2026-10-13    |            66 |         1 |
| CUST00556  | Krishna Pillai       | 2026-10-14    |            65 |         1 |
| CUST01086  | Saanvi Bansal        | 2026-10-14    |            65 |         0 |
| CUST01184  | Dev Kumar            | 2026-10-14    |            65 |         0 |
| CUST01268  | Pooja Agarwal        | 2026-10-14    |            65 |         1 |
| CUST01582  | Olivia Bose          | 2026-10-14    |            65 |         0 |
| CUST01696  | Nisha Chatterjee     | 2026-10-14    |            65 |         1 |
| CUST02010  | Rohan Saxena         | 2026-10-14    |            65 |         1 |
| CUST02325  | Pari Pandey          | 2026-10-14    |            65 |         1 |
| CUST03126  | Riya Chatterjee      | 2026-10-14    |            65 |         0 |
| CUST03285  | Nisha Joshi          | 2026-10-14    |            65 |         0 |
| CUST03763  | Pooja Mishra         | 2026-10-14    |            65 |         0 |
| CUST03934  | Anvi Iyer            | 2026-10-14    |            65 |         1 |
| CUST04009  | Shruti Pandey        | 2026-10-14    |            65 |         0 |
| CUST04172  | Dev Das              | 2026-10-14    |            65 |         1 |
| CUST04738  | Emma Sen             | 2026-10-14    |            65 |         1 |
| CUST04952  | Karan Chopra         | 2026-10-14    |            65 |         0 |
| CUST00001  | Harsh Bansal         | 2026-10-15    |            64 |         0 |
| CUST00640  | Divya Kulkarni       | 2026-10-15    |            64 |         1 |
| CUST00739  | Varun Pandey         | 2026-10-15    |            64 |         0 |
| CUST01198  | Aadhya Bhat          | 2026-10-15    |            64 |         1 |
| CUST01444  | Sophia Pandey        | 2026-10-15    |            64 |         1 |
| CUST01877  | Riya Desai           | 2026-10-15    |            64 |         1 |
| CUST02222  | Pari Chopra          | 2026-10-15    |            64 |         0 |
| CUST02333  | Ananya Kulkarni      | 2026-10-15    |            64 |         0 |
| CUST03193  | Ishaan Bose          | 2026-10-15    |            64 |         1 |
| CUST03283  | Harsh Joshi          | 2026-10-15    |            64 |         0 |
| CUST04289  | Emma Menon           | 2026-10-15    |            64 |         0 |
| CUST04442  | Aditya Menon         | 2026-10-15    |            64 |         0 |
| CUST04702  | Krishna Tiwari       | 2026-10-15    |            64 |         1 |
| CUST04972  | Vikram Rao           | 2026-10-15    |            64 |         0 |
| CUST00297  | Olivia Nair          | 2026-10-16    |            63 |         0 |
| CUST00581  | Saanvi Malhotra      | 2026-10-16    |            63 |         1 |
| CUST00819  | Meera Kapoor         | 2026-10-16    |            63 |         1 |
| CUST01593  | Kunal Tiwari         | 2026-10-16    |            63 |         0 |
| CUST01770  | Noah Bansal          | 2026-10-16    |            63 |         0 |
| CUST03023  | Saanvi Singh         | 2026-10-16    |            63 |         0 |
| CUST03221  | Noah Agarwal         | 2026-10-16    |            63 |         0 |
| CUST03526  | Priya Malhotra       | 2026-10-16    |            63 |         0 |
| CUST03708  | Reyansh Iyer         | 2026-10-16    |            63 |         1 |
| CUST04037  | Sai Bansal           | 2026-10-16    |            63 |         1 |
| CUST04410  | Amit Kapoor          | 2026-10-16    |            63 |         0 |
| CUST04859  | Dev Nair             | 2026-10-16    |            63 |         1 |
| CUST00081  | Rahul Kapoor         | 2026-10-17    |            62 |         0 |
| CUST00398  | Aadhya Rao           | 2026-10-17    |            62 |         0 |
| CUST00478  | Myra Pandey          | 2026-10-17    |            62 |         0 |
| CUST00550  | Varun Agarwal        | 2026-10-17    |            62 |         0 |
| CUST00656  | Ayaan Pillai         | 2026-10-17    |            62 |         1 |
| CUST00926  | Dev Tiwari           | 2026-10-17    |            62 |         0 |
| CUST01079  | Kavya Sharma         | 2026-10-17    |            62 |         0 |
| CUST01218  | Meera Sharma         | 2026-10-17    |            62 |         1 |
| CUST01286  | Rohan Kulkarni       | 2026-10-17    |            62 |         1 |
| CUST02326  | Vikram Kapoor        | 2026-10-17    |            62 |         1 |
| CUST02487  | Siddharth Joshi      | 2026-10-17    |            62 |         0 |
| CUST02805  | Vivaan Saxena        | 2026-10-17    |            62 |         0 |
| CUST03168  | Neha Reddy           | 2026-10-17    |            62 |         1 |
| CUST03278  | Siddharth Kapoor     | 2026-10-17    |            62 |         0 |
| CUST03855  | Sophia Joshi         | 2026-10-17    |            62 |         1 |
| CUST04349  | Sneha Chatterjee     | 2026-10-17    |            62 |         1 |
| CUST04391  | Varun Gupta          | 2026-10-17    |            62 |         0 |
| CUST04568  | Krishna Desai        | 2026-10-17    |            62 |         1 |
| CUST04627  | Vihaan Desai         | 2026-10-17    |            62 |         0 |
| CUST04812  | Anvi Mishra          | 2026-10-17    |            62 |         1 |
| CUST04818  | Sneha Chopra         | 2026-10-17    |            62 |         0 |
| CUST00268  | Aditya Bhat          | 2026-10-18    |            61 |         1 |
| CUST00601  | Nikhil Patel         | 2026-10-18    |            61 |         1 |
| CUST01222  | Myra Sen             | 2026-10-18    |            61 |         0 |
| CUST01718  | Priya Rao            | 2026-10-18    |            61 |         1 |
| CUST02765  | Aarav Kumar          | 2026-10-18    |            61 |         0 |
| CUST02797  | Aditya Chopra        | 2026-10-18    |            61 |         0 |
| CUST02842  | Tanvi Kumar          | 2026-10-18    |            61 |         1 |
| CUST03250  | Saanvi Gupta         | 2026-10-18    |            61 |         1 |
| CUST03633  | Maya Sen             | 2026-10-18    |            61 |         1 |
| CUST03801  | Saanvi Kumar         | 2026-10-18    |            61 |         0 |
| CUST03873  | Arjun Pillai         | 2026-10-18    |            61 |         0 |
| CUST04083  | Tara Tiwari          | 2026-10-18    |            61 |         0 |
| CUST04877  | Noah Kapoor          | 2026-10-18    |            61 |         0 |
+------------+----------------------+---------------+---------------+-----------+

SELECT
    IsChurned,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(TotalSessions), 2) AS Average_Sessions,
    ROUND(AVG(FeedbackScore), 2) AS Average_Feedback
FROM CustomerSubscriptions
GROUP BY IsChurned;
+-----------+-----------------+------------------+------------------+
| IsChurned | Total_Customers | Average_Sessions | Average_Feedback |
+-----------+-----------------+------------------+------------------+
|         0 |            3289 |            28.21 |             7.60 |
|         1 |            1711 |             5.96 |             4.23 |
+-----------+-----------------+------------------+------------------+

SELECT
    ->     FeedbackScore,
    ->     COUNT(*) AS Total_Customers,
    ->     SUM(IsChurned) AS Churned_Customers,
    ->     ROUND(
    ->         SUM(IsChurned) * 100.0 / COUNT(*), 2
    ->     ) AS Churn_Rate
    -> FROM CustomerSubscriptions
    -> GROUP BY FeedbackScore
    -> ORDER BY FeedbackScore;
+---------------+-----------------+-------------------+------------+
| FeedbackScore | Total_Customers | Churned_Customers | Churn_Rate |
+---------------+-----------------+-------------------+------------+
|             1 |             104 |               104 |     100.00 |
|             2 |             186 |               186 |     100.00 |
|             3 |             313 |               308 |      98.40 |
|             4 |             419 |               393 |      93.79 |
|             5 |             476 |               305 |      64.08 |
|             6 |             699 |               238 |      34.05 |
|             7 |            1013 |               124 |      12.24 |
|             8 |             931 |                41 |       4.40 |
|             9 |             573 |                10 |       1.75 |
|            10 |             286 |                 2 |       0.70 |
+---------------+-----------------+-------------------+------------+

