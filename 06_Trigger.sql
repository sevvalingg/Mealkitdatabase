/*
This trigger updates the inventory automatically after a recipe ingredient is inserted.
When an ingredient is used in a recipe, the corresponding stock quantity is decreased.
*/

USE MealkitDB;
GO

CREATE TRIGGER trg_UpdateInventory
ON RecipeIngredient
AFTER INSERT
AS
BEGIN
    UPDATE inv
    SET 
        inv.stockQuantity= inv.stockQuantity- i.quantity,
        inv.lastUpdated = GETDATE()
    FROM Inventory inv
    JOIN inserted i ON inv.ingredientID = i.ingredientID;
END;
GO

  
