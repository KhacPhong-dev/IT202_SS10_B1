
create view reception_patient_view as
select *
from patients;

-- PHẦN A

-- 1. kiểm tra view hiện tại
select *
from reception_patient_view;

-- 2. cập nhật tuổi sai để chứng minh lỗi
update reception_patient_view
set age = -5
where patient_id = 1;

-- kiểm tra dữ liệu gốc
select patient_id, full_name, age
from patients
where patient_id = 1;


-- PHẦN B

-- xóa view cũ
drop view reception_patient_view;

-- tạo view mới đúng yêu cầu
create view reception_patient_view as
select
    patient_id,
    full_name,
    age,
    room_number
from patients
where age > 0
with check option;

-- test lại (sẽ bị chặn)
update reception_patient_view
set age = -5
where patient_id = 1;