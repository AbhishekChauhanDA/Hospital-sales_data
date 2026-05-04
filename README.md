🏥 **Hospital Analytics Dashboard**
A end-to-end data analytics project that combines SQL-based data engineering with a Power BI dashboard to analyze hospital operations, patient visits, revenue, and doctor performance from 2020 to 2025.

📁 Project Structure
├── Hospital_CreateTable.sql     # Database schema, data cleaning, and analytical queries
├── Hospital_Dashboard.pbix      # Power BI dashboard file
└── README.md

🗄️ Database Schema
The project uses a star schema design in SQL Server with the following tables:
Dimension Tables
TableDescriptionDim_PatientPatient demographics — name, gender, DOB, locationDim_DoctorDoctor details — name, gender, years of experienceDim_DepartmentDepartment info — category and specializationDim_DiagnosisDiagnosis namesDim_TreatmentTreatment namesDim_PaymentMethodPayment method types
Fact Tables
TableDescriptionPatientVisits_2020_2021Visit records for 2020–2021PatientVisits_2022_2023Visit records for 2022–2023PatientVisits_2024Visit records for 2024PatientVisits_2025Visit records for 2025PatientVisitsConsolidated visits table (merged from all years)
Each visit record captures: Visit & Discharge Date/Time, Bill Amount, Insurance Amount, Satisfaction Score, and Wait Time.

🧹 Data Cleaning Steps
The SQL script performs the following cleaning operations:
Patient Table

Removed rows with missing FirstName
Standardized names to proper case and created a FullName column
Normalized Gender values to Male / Female
Parsed CityStateCountry into separate City, State, and Country columns

Department Table

Removed rows with missing DepartmentCategory
Dropped redundant HOD and DepartmentName columns
Renamed Specialization to DepartmentName

Visits Table

Merged all four yearly visit tables into a single consolidated PatientVisits table using UNION ALL


📊 Analytical Queries
The SQL script includes 10 business questions answered with queries:
#QuestionQ1Distinct patients treated per doctorQ2Revenue split and total visits by payment methodQ3Average bill amount by patient age group (Under 18 / Young Adult / Middle Age / Senior)Q4Total revenue and visit count per departmentQ5Departments ranked by revenue within each department categoryQ6Average satisfaction score and wait time per departmentQ7Total visits on weekdays vs weekendsQ8Monthly visits with running cumulative totalQ9Top doctors by average satisfaction score (minimum 100 visits)Q10Most commonly prescribed treatment for each diagnosis
Techniques used: CTEs, Window Functions (DENSE_RANK, ROW_NUMBER, SUM OVER), DATENAME, DATEDIFF, PARSENAME, COALESCE, and aggregate functions.

📈 Power BI Dashboard
The .pbix file connects to the cleaned SQL database and visualizes key hospital KPIs including:

Patient visit trends over time
Revenue by department and payment method
Doctor performance metrics
Patient satisfaction and wait time analysis


🚀 Getting Started
Prerequisites

SQL Server (or SQL Server Express)
Power BI Desktop


