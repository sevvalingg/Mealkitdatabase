/*This stored procedure retrieves delivery information for a specific customer.
It uses a parameterized query to ensure secure and reusable access to delivery data.
*/

USE MealkitDB;
GO

CREATE PROCEDURE GetCustomerDeliveries
    @customerID INT
AS
BEGIN
    SELECT 
        c.firstName,
        c.lastName,
        d.deliveryDate,
        d.deliveryStatus
    FROM Customer c
    JOIN Subscription s ON c.customerID = s.customerID
    JOIN DeliverySchedule ds ON s.subscriptionID = ds.subscriptionID
    JOIN Delivery d ON ds.scheduleID = d.scheduleID
    WHERE c.customerID = @customerID;
END;
GO


/*Execute this part to inspect Procedure*/
EXEC GetCustomerDeliveries 1;

