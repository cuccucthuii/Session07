create table book (
    book_id serial primary key ,
    title varchar(255),
    author varchar(100),
    genre varchar(50),
    price decimal(10,2),
    description text,
    created_at timestamp default CURRENT_TIMESTAMP
);

-- Tạo các chỉ mục phù hợp để tối ưu truy vấn sau:
create index idx_book_author on book(author);
select * from book where author ilike '%Rowling%';

create index idx_book_genre on book using hash (genre);
select * from book where genre = 'Fantasy';

-- So sánh thời gian truy vấn trước và sau khi tạo Index (dùng EXPLAIN ANALYZE)
explain analyse select * from book where author ilike '%Rowling%';
explain analyse select * from book where genre = 'Fantasy';

drop index idx_book_genre;
-- Thử nghiệm các loại chỉ mục khác nhau:
-- B-tree cho genre
-- GIN cho title hoặc description (phục vụ tìm kiếm full-text)
create index idx_book_genre on book(genre);
create index idx_book_title on book using gin(title);

-- Tạo một Clustered Index (sử dụng lệnh CLUSTER) trên bảng book theo cột genre và kiểm tra sự khác biệt trong hiệu suất
create index idx_book_genre4 on book(genre);
cluster book using idx_book_genre4;

-- Viết báo cáo ngắn (5-7 dòng) giải thích:
-- Loại chỉ mục nào hiệu quả nhất cho từng loại truy vấn?
    /*
     Loại chỉ mục hiệu quả và thường hay được sử dụng nhất đó chính là B-tree Index.
     Đây là 1 loại index phổ biến nhất. Nó giúp làm tăng tốc độ truy vấn và có thể
     sử dụng các toán tử so sánh = > < BETWEEN.
     Nhưng nó se khong hiệu quả với các cấu trúc phức tạp như JsonB, mảng.
     */
-- Khi nào Hash index không được khuyến khích trong PostgreSQL?
    /*
     khi mà muốn so sánh sử dụng các toán tử như > < BETWEEN bởi vì Hash index
     chỉ tối ưu với toán tử =.
     */