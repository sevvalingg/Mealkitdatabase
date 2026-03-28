USE MealKitDB;
GO

/*
Trigger Name : TR_CreateMealKitAfterDelivery
Description  : Automatically creates a MealKit record
               when a delivery is marked as completed.
2200005270
IBRAHIM MUTLU
2200004208
sevval boyraz
*/

CREATE TRIGGER TR_CreateMealKitAfterDelivery
ON Delivery
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Insert MealKit only for newly completed deliveries
    INSERT INTO MealKit (deliveryID, kitNote)
    SELECT 
        i.deliveryID,
        'Auto-generated after delivery completion'
    FROM inserted i
    LEFT JOIN MealKit mk ON i.deliveryID = mk.deliveryID
    WHERE 
        i.deliveryStatus = 1
        AND mk.deliveryID IS NULL;
END;
GO


/*To test Execute this part*/
--UPDATE Delivery
--SET deliveryStatus = 1
--WHERE deliveryID = 2;

--SELECT * FROM MealKit WHERE deliveryID = 2;


