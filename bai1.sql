create database bai1;

use bai1;

-- phần a
CALL CancelAppointment(1);   -- thay 1 bằng một appointment_id hợp lệ tồn tại trong bảng

-- Lỗi xảy ra khi thực thi lệnh UPDATE bên trong procedure.
-- phần b
--  Xóa thủ tục cũ:
 DROP PROCEDURE  CancelAppointment;
 
 DELIMITER //

CREATE PROCEDURE CancelAppointment(
IN p_appointment_id INT
)
BEGIN
    -- Cập nhật trạng thái lịch khám thành "Đã hủy"
    UPDATE Appointments
    SET status = 'Đã hủy'
    WHERE appointment_id = p_appointment_id;
    
END //

DELIMITER ;