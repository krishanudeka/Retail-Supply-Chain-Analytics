# Data



This project uses the **Global Superstore** retail sales dataset from Kaggle.



## Dataset Source



- Source platform: Kaggle

- Dataset name: Global Superstore dataset

- Source link: https://www.kaggle.com/code/yorkyong/global-superstore-dataset-data-exploration/input



## Data Preparation Notes



The original dataset was provided in Excel format. For this project, the data was prepared for use in MySQL by converting it into CSV format and importing it into a staging table.



The SQL workflow then performed:



1. Staging table creation

2. Data quality checks

3. Data cleaning and standardization

4. Normalized relational table creation

5. Population of dimension and fact-style tables

6. Creation of Power BI reporting views



## Raw Data Availability



The raw dataset file is not included in this repository due to licensing and file-size considerations.



To reproduce the project:



1. Download the Global Superstore dataset from the Kaggle source linked above.

2. Convert or save the source file as CSV if needed.

3. Place the CSV file in this `data` folder.

4. Run the SQL scripts in the `sql` folder in numerical order.

