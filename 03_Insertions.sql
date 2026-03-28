/*This script ensures Data insertion 
2200005270
IBRAHIM MUTLU 
sevval boyraz 2200004208 */



/*STAFF insertion*/
INSERT INTO Staff (firstName, lastName, phone, staffRole)
VALUES
('�brahim', 'Mutlu', '05359217323', 'Driver'),
('E�ref', 'Tek', '05559876543', 'Food Preparer'),
('Vael', 'Kokach', NULL, 'Driver'),
('�evval', 'Boyraz', '05438882712', 'Driver');

/*CUSTOMER insertion*/
INSERT INTO Customer (firstName, lastName, email, phone, addressLine, city, zipcode)
VALUES
('Ahmet', 'Yilmaz', 'ahmet.yilmaz@gmail.com', '05551234567', 'Ataturk Cd. No:12', 'Istanbul', '34000'),
('Elif', 'Kaya', 'elif.kaya@gmail.com', '05329876543', 'Cumhuriyet Sk. No:5', 'Ankara', '06000'),
('Mehmet', 'Demir', 'mehmet.demir@gmail.com', '05441233344', 'Bagdat Cd. No:210', 'Istanbul', '34728'),
('Zeynep', 'Aydin', 'zeynep.aydin@gmail.com', '05441112233', 'Buca Cd. No:12', 'Izmir', '35000'),
('Burak', 'Celik', 'burak.celik@gmail.com', '05067778899', 'Sahil Yolu No:44', 'Antalya', '07000'),
('Seda', 'Arslan', 'seda.arslan@gmail.com', '054329822911', 'Iskender sk. No:1', 'Bursa', '16000'),
('Can', 'Ozkan', 'can.ozkan@gmail.com', '05553334455', 'Universite Mah. No:7', 'Eskisehir', '26000'),
('Akhan', 'Akbulut' , 'a.akbulut@iku.edu.tr' ,'05430902343' , 'Atakoy 7-8-9 Kultur uni.', 'Istanbul' , '34162');

/*MEALPLAN insertion*/
INSERT INTO MealPlan (planName, planDescription)
VALUES
('Basic', 'Standard meal plan'),
('Vegan', 'Plant based meals'),
('Fitness', 'High protein meals'),
('GalatasaraySpecialized' , 'For GS Fans');

/*RECIPE insertion*/
INSERT INTO Recipe (recipeName, calories)
VALUES
('Chicken Bowl', 650),
('Vegan Lentil Stew', 480),
('Beef Stir Fry', 700),
('Pasta Alfredo', 620);

/*INGREDIENT insertion*/
INSERT INTO Ingredient (ingredientName, unit)
VALUES
('Chicken Breast', 'gram'),
('Lentil', 'gram'),
('Beef', 'gram'),
('Pasta', 'gram'),
('Cream', 'ml');

/*INVENTORY insertion*/
INSERT INTO Inventory (ingredientID, stockQuantity , lastUpdated)
VALUES
(1, 5000, GETDATE()),
(2, 3000, GETDATE()),
(3, 4000, GETDATE()),
(4, 6000, GETDATE()),
(5, 2000, GETDATE());


/*RECIPEINGREDIENT insertion*/
INSERT INTO RecipeIngredient (recipeID, ingredientID, quantity)
VALUES
(1, 1, 250),  -- Chicken Bowl -> Chicken
(2, 2, 200),  -- Vegan Stew -> Lentil
(3, 3, 300),  -- Beef Stir Fry -> Beef
(4, 4, 200),  -- Pasta -> Pasta
(4, 5, 100);  -- Pasta -> Cream

/*MEALPLANRECIPE insertion*/
INSERT INTO MealPlanRecipe (mealPlanID, recipeID)
VALUES
(1, 1),
(1, 4),
(2, 2),
(3, 1),
(3, 3);

/*SUBSCRIPTION insertion*/
INSERT INTO Subscription (customerID, startDate, endDate, isActive)
VALUES
(1, '2025-01-01', NULL, 1),
(2, '2025-01-02', NULL, 1),
(3, '2025-01-03', NULL, 1),
(4, '2025-01-04', NULL, 1),
(5, '2025-01-05', NULL, 1),
(6, '2025-01-06', NULL, 1),
(7, '2025-01-07', NULL, 1),
(8, '2024-11-01', '2025-01-01', 0);

/*DELIVERYSCHEDULE insertion*/ 
INSERT INTO DeliverySchedule (subscriptionID, deliveryDay)
VALUES
(1, 'Monday'),
(2, 'Tuesday'),
(3, 'Wednesday'),
(4, 'Thursday'),
(5, 'Friday'),
(6, 'Monday'),
(7, 'Wednesday'),
(8, 'Friday');

/*DELIVERY insertion*/ 
INSERT INTO Delivery (scheduleID, staffID, deliveryDate, deliveryStatus)
VALUES
(1, 1, '2025-01-08', 1),
(2, 3, '2025-01-09', 1),
(3, 4, '2025-01-10', 1),
(4, 1, '2025-01-11', 1),
(5, 3, '2025-01-12', 1),
(6, 4, '2025-01-13', 1),
(7, 1, '2025-01-14', 1),
(8, 3, '2024-12-20', 0);  

/*MEALKIT insertion*/
INSERT INTO MealKit (deliveryID, kitNote)
VALUES
(1, 'Standard box'),
(2, 'Handle with care'),
(3, 'Vegan ingredients'),
(4, 'Fitness plan'),
(5, 'Extra ice pack'),
(6, NULL),
(7, 'No allergens');

/*SUBSCRIPTIONMEALPLAN insertion*/
INSERT INTO SubscriptionMealPlan (subscriptionID, mealPlanID)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 1),
(5, 4),
(6, 2),
(7, 3),
(8, 1);

/*PAYMENT insertion*/
INSERT INTO Payment (subscriptionID, amount, paymentDate, paymentType, paymentInfo)
VALUES
(1, 499.99, '2025-01-01', 'Credit Card', 'Monthly payment'),
(2, 399.99, '2025-01-02', 'Debit Card', 'Vegan plan'),
(3, 549.99, '2025-01-03', 'Credit Card', 'Fitness plan'),
(4, 499.99, '2025-01-04', 'Cash', 'Basic plan'),
(5, 699.99, '2025-01-05', 'Credit Card', 'GS Special'),
(6, 399.99, '2025-01-06', 'Debit Card', 'Vegan plan'),
(7, 549.99, '2025-01-07', 'Credit Card', 'Fitness plan'),
(8, 299.99, '2024-11-01', 'Cash', 'Cancelled subscription');


