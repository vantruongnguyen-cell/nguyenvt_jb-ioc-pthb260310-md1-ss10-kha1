-- Tạo bảng
create table products (
    id serial primary key,
    name varchar(100),
    price decimal(10,2),
    last_modified timestamp
);
-- Tạo dữ liệu mẫu
insert into products (name, price, last_modified) values
('Product A', 100, current_timestamp),
('Product B', 200, current_timestamp),
('Product C', 300, current_timestamp);

-- Tạo funtion
create or replace function update_last_modified()
returns trigger as $$
begin
    new.last_modified := current_timestamp;
    return new;
end;
$$ language plpgsql;

-- Tạo trigger
create trigger trg_update_last_modified
before update on products
for each row
execute function update_last_modified();

select * from products;

update products 
set price = 150
where id = 1;