/*This Querry tests Created Trigger for this Project*/

USE MealkitDB;
GO

-- Before
SELECT * FROM Inventory WHERE ingredientID = 3;

-- Fire trigger
INSERT INTO RecipeIngredient (recipeID, ingredientID, quantity)
VALUES (1, 3,2);

-- After
SELECT * FROM Inventory WHERE ingredientID = 2;

/*UNMARK THE COMMENT TO DROP TRIGGER*/
--DROP TRIGGER trg_UpdateInventory;
