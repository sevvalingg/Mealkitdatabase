/*Querries for Tables and Junction ones
included  parts will be added
 /*EP*/ Stands for Endpoint of Code blocks
sevval boyraz 2200004208
IBRAHIM MUTLU
2200005270



*/

USE MealkitDB;
GO

CREATE TABLE Customer (
customerID INT IDENTITY (1,1) PRIMARY KEY,
firstName VARCHAR(25) NOT NULL,
lastName VARCHAR(25) NOT NULL, 
email VARCHAR(50) NOT NULL UNIQUE, 
phone VARCHAR(20) NULL, 
addressLine VARCHAR(50) NULL,
city VARCHAR(20) NULL, 
zipcode VARCHAR(10) NULL );   /*EP*/
 
 /*  Last Updated 13.12.2025 16:23 -Ibrahim */

 CREATE TABLE Staff   (

 staffID INT IDENTITY(1,1) PRIMARY KEY,
 firstName VARCHAR(25) NOT NULL,
 lastName VARCHAR(25) NOT NULL,
 phone VARCHAR(20) NULL, 
 staffRole VARCHAR(30) NOT NULL );  /*EP*/

 /*  Last Updated 13.12.2025 16:31 -Ibrahim */

CREATE TABLE MealPlan ( 
mealPlanID INT IDENTITY(1,1) PRIMARY KEY, 
planName VARCHAR(50) NOT NULL,
planDescription VARCHAR(100) NULL ); /*EP*/

  /*  Last Updated 13.12.2025 16:36 -Ibrahim */


 CREATE TABLE Recipe (
 recipeID INT IDENTITY(1,1) PRIMARY KEY,
 recipeName VARCHAR(100) NOT NULL,
 calories INT NULL ); /*EP*/

 /*  Last Updated 13.12.2025 16:47 -Ibrahim */

 CREATE TABLE Ingredient (
 ingredientID INT IDENTITY(1,1)  PRIMARY KEY,
 ingredientName VARCHAR(100)  NOT NULL,
 unit VARCHAR(20)  NOT NULL ); /*EP*/


 CREATE TABLE Subscription (
 subscriptionID INT IDENTITY(1,1) PRIMARY KEY,
 customerID INT NOT NULL, 
 startDate DATE NOT NULL,
 endDate DATE NULL,
 isActive BIT NOT NULL,
 FOREIGN KEY (customerID) REFERENCES Customer(customerID) ); /*EP*/

 CREATE TABLE Inventory (
 ingredientID INT PRIMARY KEY,
 stockQuantity INT NOT NULL,
 lastUpdated DATE NOT NULL,
 FOREIGN KEY (ingredientID) REFERENCES Ingredient(ingredientID) ); /*EP*/ 



 CREATE TABLE SubscriptionMealPlan (
 subscriptionID INT NOT NULL,
 mealPlanID INT NOT NULL, 
 PRIMARY KEY (subscriptionID, mealPlanID),
 FOREIGN KEY (subscriptionID) REFERENCES Subscription(subscriptionID),
 FOREIGN KEY (mealPlanID) REFERENCES MealPlan(mealPlanID) );        /*EP*/ 


 CREATE TABLE MealPlanRecipe (
 mealPlanID INT NOT NULL,
 recipeID INT NOT NULL, 
 PRIMARY KEY (mealPlanID, recipeID),
 FOREIGN KEY (mealPlanID) REFERENCES MealPlan(mealPlanID),
 FOREIGN KEY (recipeID) REFERENCES Recipe(recipeID) );

 /*  Last Updated 13.12.2025 17:13 -Ibrahim */


 CREATE TABLE RecipeIngredient (
 recipeID INT NOT NULL,
 ingredientID INT NOT NULL,
 quantity DECIMAL(6,2) NOT NULL,
 PRIMARY KEY (recipeID, ingredientID),
 FOREIGN KEY (recipeID) REFERENCES Recipe(recipeID),
 FOREIGN KEY (ingredientID) REFERENCES Ingredient(ingredientID)  ); /*EP*/


 CREATE TABLE DeliverySchedule ( 
 scheduleID INT IDENTITY(1,1) PRIMARY KEY,
 subscriptionID INT NOT NULL,
 deliveryDay VARCHAR(20) NOT NULL,  
 FOREIGN KEY (subscriptionID) REFERENCES Subscription(subscriptionID) ); /*EP*/

 CREATE TABLE Delivery (
 deliveryID INT IDENTITY(1,1) PRIMARY KEY,
 scheduleID INT NOT NULL,
 staffID INT NOT NULL,
 deliveryDate DATE NOT NULL,
 deliveryStatus BIT  NOT NULL,
 FOREIGN KEY (scheduleID) REFERENCES DeliverySchedule(scheduleID),
 FOREIGN KEY (staffID) REFERENCES Staff(staffID)  ); /*EP*/



 CREATE TABLE MealKit (
 mealKitID INT IDENTITY(1,1) PRIMARY KEY,
 deliveryID INT NOT NULL UNIQUE,
 kitNote VARCHAR(100) NULL,
 FOREIGN KEY (deliveryID) REFERENCES Delivery(deliveryID)  );  /*EP*/  

 CREATE TABLE Payment (
 paymentID INT IDENTITY(1,1) PRIMARY KEY,
 subscriptionID INT NOT NULL,
 amount DECIMAL(8,2) NOT NULL,
 paymentDate DATE NOT NULL,
 paymentType VARCHAR(20) NOT NULL,
 paymentInfo VARCHAR(100) NULL,
 FOREIGN KEY (subscriptionID) REFERENCES Subscription(subscriptionID) ); /*EP*/





