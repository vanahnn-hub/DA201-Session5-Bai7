use sakila;
select*
from sakila.payment limit 10;
-- 1.Nhiệm vụ 1: Lập danh sách các Giao dịch có Giá trị Cao.
select customer_id, amount, payment_date
from sakila.payment
where payment_date > '2005-08-01' and amount > '9.00'
order by amount DESC;
-- 2. Nhiệm vụ 2: Tìm kiếm các Giao dịch Bất thường.
select payment_id, customer_id, staff_id, amount
from sakila.payment
where amount = '0.00' or (staff_id = 1 and amount = '10.00')
order by customer_id ASC;
-- 3. Nhiệm vụ 3: Phân tích và Nhận định (trong comment).
/*
1. Nhận định khách VIP
- Dựa vào Nhiệm vụ 1, nhóm khách hàng thường xuyên có giao dịch lớn (amount > 9)
có thể được xem là nhóm khách hàng VIP. 
- Việc sắp xếp amount giảm dần giúp dễ dàng xác định ai là khách chi tiêu cao nhất.
2. Giao dịch bất thường
- Giao dịch amount = 0.00 có thể là:
	+ Lỗi hệ thống khi ghi nhận thanh toán
	+ Giao dịch dùng voucher/khuyến mãi 100%
	+ Thao tác hoàn tiền
- Việc phát hiện giao dịch 0 đồng quan trọng để kiểm tra tính minh bạch và hoạt động kinh doanh.
3. Hiệu suất nhân viên
- Kết quả cho thấy nhân viên staff_id = 1 có nhiều giao dịch amount cao.
- Tuy nhiên cần thêm dữ liệu:
	+ Tổng số giao dịch theo từng nhân viên
	+ Doanh thu theo tháng
	+ Số khách hàng phục vụ
=> Để kết luận chính xác nhân viên này có hiệu suất thật sự tốt hay không.
*/