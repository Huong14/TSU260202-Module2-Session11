DELIMITER //
CREATE PROCEDURE withdraw_money(
    IN p_acc_id INT,
    IN p_amount DECIMAL(15,2)
    )
BEGIN
    DECLARE v_new_balance DECIMAL(15,2);
    START TRANSACTION;
    UPDATE accounts
    SET balance = balance - p_amount
    WHERE acc_id = p_acc_id;
    SELECT balance INTO v_new_balance
    FROM accounts
    WHERE acc_id = p_acc_id;
    IF v_new_balance < 0 THEN
    ROLLBACK;
    SELECT CONCAT('Giao dịch thất bại! Số dư không đủ.', (v_new_balance + p_amount)) AS message;
    ELSE 
    COMMIT;
    SELECT CONCAT('Rút tiền thành công!Số dư mới là:', v_new_balance) AS message;
    END IF;
END //
DELIMITER ;

CALL withdraw_money(1,5000000);

SELECT * FROM accounts WHERE acc_id = 1;

CALL withdraw_money(1,100000);

SELECT * FROM accounts WHERE acc_id = 1;
