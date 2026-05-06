CALL AddInventory(10, -50);
-- giải thích:
-- Thủ tục không kiểm tra p_quantity có phải số dương hay không
-- nên khi nhập số âm, phép cộng trở thành trừ  làm giảm tồn kho ngoài ý muốn mất hàng

DROP PROCEDURE IF EXISTS AddInventory;

DELIMITER $$
CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    DECLARE v_exists INT;

    
    IF p_quantity IS NULL OR p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be a positive number';
    END IF;

    
    SELECT COUNT(*) INTO v_exists
    FROM Inventory
    WHERE item_id = p_item_id;

    IF v_exists = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Item does not exist';
    END IF;

    -- Cập nhật tồn kho khi hợp lệ
    UPDATE Inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id;

END $$
DELIMITER ;