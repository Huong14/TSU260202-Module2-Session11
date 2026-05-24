DROP PROCEDURE IF EXISTS transfer_money;
DELIMITER //
CREATE PROCEDURE transfer_money(
     IN p_sender_id INT,
     IN p_receiver_id INT,
     IN p_amount DECIMAL(15,2)
)
BEGIN
   DECLARE v_sender_balance DECIMAL(15,2);
   DECLARE EXIT HANDLER FOR SQLEXCEPTION
   BEGIN
     ROLLBACK;
     SELECT'Giao dịch thất bại! Lỗi hệ thống' AS message;
   END;
   START TRANSACTION;
   SELECT balance INTO v_sender_balance
   FROM accounts
   WHERE acc_id = p_sender_id
   FOR UPDATE;
   IF v_sender_balance >= p_amount THEN
     UPDATE accounts
     SET balance = balance - p_amount
     WHERE acc_id = p_sender_id;
     UPDATE accounts
     SET balance = balance + p_amount
     WHERE acc_id = p_receiver_id;
     COMMIT;
     SELECT'chuyển tiền thành công!' AS message;
	ELSE 
      ROLLBACK;
      SELECT'Giao dịch thất bại! Số dư không đủ.' AS message;
	END IF;
END //
DELIMITER ;

SELECT * FROM accounts WHERE acc_id IN(4,5);
CALL transfer_money(4,5,300000);
