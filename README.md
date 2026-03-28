 MealKitDB — Meal Kit Delivery Database System

A relational database project designed to manage meal kit delivery operations, including customer subscriptions, delivery scheduling, inventory tracking, and payment processing.

Authors: Şevval Boyraz- İbrahim Mutlu

 Overview
MealKitDB is a fully structured SQL Server database that models the backend of a meal kit subscription service — similar to platforms like HelloFresh or Yemek Sepeti Market. It covers the full lifecycle of an order: from customer subscription and meal plan selection, through ingredient inventory and delivery scheduling, to payment processing and automated kit generation.

Database Schema
The database consists of 14 tables organized around the following core entities:
ModuleTables UsersCustomer, Staff Meal PlanningMealPlan, Recipe, Ingredient, RecipeIngredient, MealPlanRecipe SubscriptionsSubscription, SubscriptionMealPlan, DeliverySchedule DeliveryDelivery, MealKit OperationsInventory, Payment
Entity-Relationship Diagram
Show Image

 Project Structure
MealKitDB/
│
├── 01_Create_Tables.sql         # Table definitions with PKs, FKs, constraints
├── 03_Insertions.sql            # Sample data (customers, staff, plans, deliveries...)
├── 04_Views.sql                 # Database views for common queries
├── 05_Stored_Procedures.sql     # Stored procedure for customer delivery lookup
├── 06_Trigger.sql               # Trigger: auto-update inventory on ingredient use
├── 06_1_Trigger-Test.sql        # Trigger test script
├── 06_1_2Trigger.sql            # Trigger: auto-create MealKit on delivery completion
├── 07_Transaction.sql           # Transaction with rollback on error
├── 08_Scalar_function.sql       # Scalar function: delivery count by staff
├── 09_XML_Conversion.sql        # XML export of customer subscription data
└── MealKitDB.bak                # Full SQL Server database backup

Features
 Views
Three pre-built views for quick data access:

ActiveSubscriptions — Lists customers with currently active subscriptions
DeliveryOverview — Shows deliveries with assigned driver names
CustomerMealPlans — Maps customers to their subscribed meal plans

 Triggers
Two AFTER triggers automate key business logic:

trg_UpdateInventory — Automatically reduces stock quantity in Inventory whenever an ingredient is added to a recipe
TR_CreateMealKitAfterDelivery — Automatically creates a MealKit record when a delivery status is updated to completed (deliveryStatus = 1)

 Stored Procedure

GetCustomerDeliveries(@customerID) — Returns all delivery dates and statuses for a given customer, joining across subscriptions and schedules

 Scalar Function

GetDeliveryCountByStaff(@staffID) — Returns the total number of deliveries assigned to a specific staff member

Transaction Handling
A safe payment insertion transaction using TRY/CATCH with full ROLLBACK on failure — ensuring no partial inserts corrupt payment data.
XML Export
Exports customer and subscription data as structured XML using FOR XML PATH with a Customers root element.

 Getting Started
Prerequisites

Microsoft SQL Server (2019 or later recommended)
SQL Server Management Studio (SSMS)

Setup
Option A — Restore from backup (recommended):
sqlRESTORE DATABASE MealKitDB
FROM DISK = 'path\to\MealKitDB.bak'
WITH MOVE 'MealKitDB' TO 'C:\Data\MealKitDB.mdf',
     MOVE 'MealKitDB_log' TO 'C:\Data\MealKitDB.ldf';
Option B — Run scripts manually in order:
1. 01_Create_Tables.sql
2. 03_Insertions.sql
3. 04_Views.sql
4. 05_Stored_Procedures.sql
5. 06_Trigger.sql
6. 06_1_2Trigger.sql
7. 07_Transaction.sql
8. 08_Scalar_function.sql
9. 09_XML_Conversion.sql

Sample Queries
sql-- Get all deliveries for customer #1
EXEC GetCustomerDeliveries 1;

-- Check delivery count for staff member #1
SELECT dbo.GetDeliveryCountByStaff(1) AS TotalDeliveries;

-- View active subscriptions
SELECT * FROM ActiveSubscriptions;

-- Export customer-subscription data as XML
SELECT c.customerID, c.firstName, c.lastName,
       s.subscriptionID, s.startDate, s.endDate, s.isActive
FROM Customer c
JOIN Subscription s ON c.customerID = s.customerID
FOR XML PATH('CustomerSubscription'), ROOT('Customers');

 Sample Data Highlights

8 customers across Istanbul, Ankara, İzmir, Antalya, Bursa, Eskişehir
4 staff members (Drivers & Food Preparers)
4 meal plans: Basic, Vegan, Fitness, GalatasaraySpecialized
4 recipes with ingredient mappings and calorie info
8 subscriptions (7 active, 1 expired)
8 deliveries with real scheduling and status tracking
8 payments in multiple payment types (Credit Card, Debit Card, Cash)
