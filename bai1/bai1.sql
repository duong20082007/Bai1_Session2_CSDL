-- 1. Lỗi sai lệch tiền bạc:
-- NN: Khai báo giữ 2 số lẻ là không đủ không gian
-- Khi thực hiện phép nhân/chia như tính thuế VAT hay chiết khấu, kết quả thường dài hơn 2 số lẻ
-- Hệ thống tự động làm tròn hoặc cắt xén phần dư này, tích luỹ lâu ngày gây thất thoát lớn
-- 2. Lỗi lãng phí tài nguyên 
-- Dù tiết kiệm ổ cứng, nhưng khi đưa dữ liệu vào xử lý, 
-- bộ nhớ RAM vẫn cấp phát dựa trên kích thước tối đa được khai báo
-- Tên sản phẩm ngắn nhưng khai báo trần quá cao sẽ làm RAM bị chiếm dụng vô ích và nhanh đầy

create table products (
	id int primary key,
    product_name varchar(100),
    price decimal(18,4),
    product_description text
);