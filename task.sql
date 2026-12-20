USE ShopDB; 

DELIMITER //
CREATE PROCEDURE get_warehouse_product_inventory(
    ID INT
)
BEGIN
    SELECT
        Products.Name as ProductName,
        ProductInventory.WarehouseAmount as Amount
        FROM ProductInventory
        JOIN Products ON ProductInventory.ProductID = Products.ID
        WHERE ProductInventory.WarehouseID = ID;
END //
DELIMITER ;
