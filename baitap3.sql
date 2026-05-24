CREATE TABLE transactions(
    tran_id INT PRIMARY KEY AUTO_INCREMENT,
    acc_id INT,
    amount DECIMAL(15,2),
    log_message VARCHAR(255),
    tran_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(acc_id) REFERENCES accounts(acc_id)
);

DELIMITER //
CREATE PROCEDURE deposit_with_logging(
    IN p_acc_id INT,
    IN p_amount DECIMAL(15,2)
    )
BEGIN
   DECLARE EXIT HANDLER FOR SQLEXCEPTION
   BEGIN
     ROLLBACK;
     SELECT 'Đã xảy ra lỗi hệ thống! Giao dịch bị hủy' AS status;
	END;
   START TRANSACTION;
     UPDATE accounts
     SET balance = balance + p_amount
     WHERE acc_id = p_acc_id;
     INSERT INTO transactions(acc_id,amount,log_message)
     VALUES(p_acc_id,p_amount,'Nạp tiền vào tài khoản');
     COMMIT;
     SELECT'Nạp tiền thành công' AS status;
END //
DELIMITER ;

SELECT * FROM accounts WHERE acc_id = 3;
SELECT * FROM transactions;

CALL deposit_with_logging(3,1000000);