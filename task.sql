USE ShopDB; 
DELIMITER //
CREATE PROCEDURE get_warehouse_product_inventory( 
	IN NameFilter INT
)
BEGIN
    SELECT Products.Name, ProductInventory.WarehouseAmount
    FROM ProductInventory
    JOIN Products ON ProductInventory.ProductID = Products.ID
    WHERE ProductInventory.WarehouseID=  NameFilter;
END //
DELIMITER ;

-- Create your stored procedure here
