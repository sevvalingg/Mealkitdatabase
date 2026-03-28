-- Converts customer and subscription data into XML format
--2200005270 IBRAHIM MUTLU 
-- 2200004208 sevval boyraz
USE MealKitDB
GO 

SELECT
    c.customerID,
    c.firstName,
    c.lastName,
    s.subscriptionID,
    s.startDate,
	s.endDate,
	s.isActive
	
FROM Customer c
JOIN Subscription s ON c.customerID = s.customerID
FOR XML PATH('CustomerSubscription'), ROOT('Customers');
GO



