USE ShopDB; 

-- Create your stored procedure here
DELIMITER //
CREATE PROCEDURE get_warehouse_product_inventory(IN warehouse_id INT)
BEGIN
  SELECT Products.Name, ProductInventory.WarehouseAmount FROM ProductInventory
  INNER JOIN Products ON ProductInventory.ProductID = Products.ID
  WHERE ProductInventory.WarehouseID = warehouse_id;
END//

DELIMITER ;

CALL get_warehouse_product_inventory(2);
