/*This SQL Script includes Coded views for project

2200005270
IBRAHIM MUTLU
2200004208 sevval boyraz
*/


USE MealkitDB;
GO

--View 1 � Active Subscriptions
CREATE VIEW ActiveSubscriptions AS
SELECT c.firstName, c.lastName, s.startDate
FROM Customer c
JOIN Subscription s ON c.customerID = s.customerID
WHERE s.isActive = 1;
GO 

-- View 2 � Delivery Overview
CREATE VIEW DeliveryOverview
AS
SELECT 
    d.deliveryID,
    d.deliveryDate,
    st.firstName AS driverName,
    st.lastName AS driverSurname
FROM Delivery d
JOIN Staff st ON d.staffID = st.staffID;
GO

--View 3 � Customer Meal Plans
CREATE VIEW CustomerMealPlans
AS
SELECT 
    c.firstName,
    c.lastName,
    mp.planName
FROM Customer c
JOIN Subscription s ON c.customerID = s.customerID
JOIN SubscriptionMealPlan smp ON s.subscriptionID = smp.subscriptionID
JOIN MealPlan mp ON smp.mealPlanID = mp.mealPlanID;
GO

/*Select and Execute this Part to inspect views*/
SELECT * FROM ActiveSubscriptions;
SELECT * FROM DeliveryOverview;
SELECT * FROM CustomerMealPlans;
