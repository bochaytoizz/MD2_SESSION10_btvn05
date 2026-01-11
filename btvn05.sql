USE Session10_DB;
CREATE   TABLE  ProductSummary(
`Summary_ID` INT PRIMARY KEY,
`Total_Quantity` INT
);


DELIMITER // 
CREATE TRIGGER AfterProductUpdateSummary 
AFTER UPDATE 
ON Products 
FOR EACH ROW 
BEGIN
             IF OLD.quantity <> NEW.quantity THEN 
             UPDATE ProductSummary 
             SET Total_Quantity = (
                                   SELECT  SUM(quantity)
                                   FROM Products 
                                   )
			WHERE  Summary_ID = 1;
            END IF;
END //
DELIMITER ;

insert into ProductSummary(Summary_ID)
values(1);

UPDATE Products
SET quantity = 100
WHERE product_id = 2;