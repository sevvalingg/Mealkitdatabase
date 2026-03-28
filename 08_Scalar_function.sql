/*This Querry Creates a FUNCTION to 
Return the total number of deliveries assigned to a staff member
2200004208 sevval boyraz
2200005270
IBRAHIM MUTLU

*/

USE MealkitDB;
GO

CREATE FUNCTION dbo.GetDeliveryCountByStaff (@staffID INT)
RETURNS INT
AS
BEGIN
    DECLARE @deliveryCount INT;

    SELECT @deliveryCount = COUNT(*)
    FROM Delivery
    WHERE staffID = @staffID;

    RETURN @deliveryCount;
END;
GO



/*Deselect comment part for testing*/

--SELECT dbo.GetDeliveryCountByStaff(1) AS TotalDeliveries;
