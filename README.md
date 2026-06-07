# 🎬 Netflix Data Analysis (SQL)

## 📘 Project Information

This project provides an in-depth analysis of Netflix content data using MySQL. The goal is to explore and uncover trends in Netflix's content library — including content type distribution, popular genres, top countries, ratings, and more — through structured SQL queries.

---

## 🎯 Business Problem

Streaming platforms like Netflix need to understand their content library to make strategic decisions around content acquisition, regional targeting, and audience engagement. Key questions addressed in this project:

* What is the ratio of Movies vs TV Shows on Netflix?
* What are the most common content ratings for each type?
* Which countries produce the most Netflix content?
* What genres are most represented on the platform?
* How has content addition evolved over the years?
* Which actors and directors appear most frequently?

This analysis provides actionable insights through structured SQL queries to assist in content strategy and business planning.

---

## 🗂️ Dataset

**Dataset Source:** The data used is stored in this repository (or can be replaced with similar Netflix titles data).

**Sample Columns:**
`show_id`, `type`, `title`, `director`, `cast`, `country`, `date_added`, `release_year`, `rating`, `duration`, `listed_in`, `description`

---

## 🛠️ Technologies Used

* **MySQL**
  * DDL & DML Queries
  * Aggregate Functions (`COUNT`, `GROUP BY`, `ORDER BY`)
  * Window Functions (`ROW_NUMBER`, `PARTITION BY`)
  * String Functions (`LIKE`, `REPLACE`, `SUBSTRING_INDEX`)
  * Date Functions (`STR_TO_DATE`, `DATE_SUB`, `CURDATE`)
  * Conditional Logic (`CASE WHEN`)

---

## 🔁 Workflow

**Step 1: Database Setup**
* Created a new database `Netflix`
* Imported the `netflix_titles` dataset into MySQL

**Step 2: Exploratory Analysis**
* Explored the dataset structure using `SELECT *`
* Counted total records and identified column types

**Step 3: Business Query Analysis**
* Wrote 15 structured SQL queries to answer key business questions
* Used advanced SQL techniques including window functions, string parsing, and date filtering

**Step 4: Insight Generation**
* Derived meaningful insights from query results
* Identified content trends, top contributors, and content categorization

---

## 📊 Results / Insights

* Movies make up the majority of Netflix's content library compared to TV Shows.
* **TV-MA** and **TV-14** are the most common ratings across content types.
* The **United States, India, and the United Kingdom** are the top content-producing countries.
* India shows a consistent rise in content releases, with peak years in the late 2010s.
* A significant portion of content lacks director information, indicating data quality gaps.
* Content containing keywords like *kill* and *violence* accounts for a notable share of the library.

These findings can help Netflix's content strategy team prioritize regional investments, manage content ratings, and improve metadata quality.

---

## ▶️ How to Run the Project

**Clone or Download the Repository**

```bash
git clone https://github.com/komal9918/Netflix_SQL_Analysis.git
```


**Run the Queries**
* Open the `.sql` file in MySQL Workbench
* Execute queries one by one or all at once to view results



## 🙋‍♀️ Author

**Komal**
Aspiring Data Analyst | SQL | Excel | Power BI
[GitHub Profile]([https://github.com/komal9918](https://github.com/komal9918/Netflix-Content-Strategy-Analysis-using-SQL/new/main?filename=README.md))
