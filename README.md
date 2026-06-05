# 🏥 Hospital Management System — Software Testing & Debugging

> Manual Testing + SQL Backend Validation + Defect Lifecycle Management
> Healthcare Domain QA Project

---

## 📌 Project Overview

The **Hospital Management System** project was developed as part of a comprehensive QA testing portfolio focused on validating healthcare software workflows and backend data integrity. The project involved end-to-end software testing activities across critical hospital management modules including Patient Registration, Appointment Booking, Doctor Management, and Billing systems.

This project demonstrates strong knowledge of **Software Development Life Cycle (SDLC)**, **Software Testing Life Cycle (STLC)**, manual testing methodologies, debugging, defect lifecycle management, SQL backend validation, and Agile QA practices.

---

## 🚀 Technologies & Tools Used

* **Manual Testing**
* **JIRA**
* **SQL / MySQL**
* **Java (Core Concepts)**
* **Postman**
* **SDLC / STLC**
* **Agile Methodology**
* **GitHub**

---

## 🎯 Key Responsibilities

* Designed and executed detailed test cases for healthcare workflows.
* Performed Functional, Regression, Integration, and Negative Testing.
* Conducted backend database validation using SQL/MySQL queries.
* Identified, tracked, and verified software defects using JIRA.
* Participated in defect lifecycle management and retesting activities.
* Created QA documentation including Test Plans, RTM, Bug Reports, and Execution Reports.
* Collaborated with developers during defect discussions and sprint activities.

---

## 🧪 Modules Tested

### ✅ Patient Registration

* Validated patient information entry and mandatory field checks.
* Tested duplicate patient handling and validation rules.
* Verified proper data storage in backend database.

### ✅ Appointment Booking

* Tested doctor availability and appointment scheduling workflows.
* Validated date/time selection and booking restrictions.
* Identified critical double-booking logic defects.

### ✅ Doctor Management

* Verified doctor creation, update, and deletion workflows.
* Tested inactive doctor visibility and role-based access validation.
* Performed backend validation for doctor records.

### ✅ Billing Module

* Tested bill generation, discount calculations, and payment handling.
* Verified invoice calculations and billing accuracy.
* Identified defects related to invalid payment scenarios.

---

## 🐞 Defects Identified

A total of **12 defects** were identified during testing:

| Severity | Count |
| -------- | ----- |
| Critical | 2     |
| High     | 5     |
| Medium   | 4     |
| Low      | 1     |

### Examples of Critical Defects

* Double-booking allowed for same doctor and appointment slot.
* Doctor with active appointments could be deleted from the system.

### Examples of High Severity Defects

* Future Date of Birth accepted during patient registration.
* Invalid phone numbers saved successfully.
* Discount percentage greater than 100% accepted.
* Past appointment dates selectable.
* Inactive doctor displayed in booking dropdown.

---

## 🛠️ SQL Backend Validation

Performed backend validation using **18+ MySQL queries** involving:

* JOIN operations
* GROUP BY clauses
* Aggregate functions
* INSERT validation
* UPDATE validation
* DELETE validation
* COUNT validation

### Validation Areas

* Patient data consistency
* Appointment record validation
* Billing transaction verification
* Doctor availability validation
* Relational database integrity checks

---

## 📋 Testing Techniques Applied

* Boundary Value Analysis (BVA)
* Equivalence Partitioning (EP)
* Negative Testing
* Functional Testing
* Regression Testing
* Integration Testing
* Usability Testing

---

## 🔄 Defect Lifecycle Activities

* Bug Identification
* Bug Reporting
* Severity/Priority Classification
* Retesting
* Regression Verification
* Defect Closure Validation

All defects were tracked using **JIRA** with detailed:

* Reproduction steps
* Screenshots
* Expected vs Actual Results
* Severity and Priority details

---

## 🤝 Agile Collaboration

* Participated in Agile sprint ceremonies and QA discussions.
* Collaborated with developers for issue clarification and defect resolution.
* Shared testing updates and execution summaries with the team.
* Contributed to improving application stability and software quality.

---

## 📚 Key Skills Demonstrated

✔ Manual Testing
✔ Software Testing & Debugging
✔ Defect Lifecycle Management
✔ SQL Backend Validation
✔ Healthcare Domain Testing
✔ Problem Solving & Root Cause Analysis
✔ Agile QA Collaboration
✔ JIRA Bug Tracking
✔ QA Documentation
✔ Communication Skills

---

## 📂 Repository Structure

```bash
/HMS-QA-Testing-Project
│
├── HMS_Testing_Project.xlsx
├── hms_sql_validation.sql
├── screenshots/
├── bug-reports/
├── test-cases/
└── README.md
```

---

## 📈 Project Outcome

This project strengthened practical knowledge in:

* Software Testing Processes
* Healthcare Application QA
* SQL Backend Validation
* Defect Management
* Agile Collaboration
* Real-world QA Documentation

The project successfully demonstrated the ability to perform end-to-end testing activities in a healthcare software environment while ensuring application quality, database consistency, and reliable defect management.
