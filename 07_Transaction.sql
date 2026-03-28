/*
 This transaction attempts to insert a payment record.
 If an error occurs all changes are rolled back. */

USE MealkitDB;
GO

BEGIN TRY
    BEGIN TRANSACTION;

    INSERT INTO Payment (subscriptionID, amount, paymentDate, paymentType, paymentInfo)
    VALUES (1, 299.99, GETDATE(), 'Credit Card', 'Monthly subscription payment');

    -- Intentional error: invalid subscriptionID to force rollback
    INSERT INTO Payment (subscriptionID, amount, paymentDate, paymentType)
    VALUES (9999, 199.99, GETDATE(), 'Credit Card');

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    ROLLBACK TRANSACTION;

    PRINT 'Transaction failed. All changes were rolled back.';
END CATCH;
GO