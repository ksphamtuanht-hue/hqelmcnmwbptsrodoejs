-- Chạy đoạn SQL này trong Supabase: Project > SQL Editor > New query > Run

create table if not exists kv_store (
  key text primary key,
  value jsonb not null,
  updated_at timestamptz not null default now()
);

-- Bật Row Level Security rồi cho phép đọc/ghi công khai bằng anon key.
-- Lưu ý bảo mật: ai có link web + anon key đều có thể sửa dữ liệu.
-- Phù hợp cho nhóm nội bộ dùng chung; nếu cần phân quyền chặt hơn,
-- có thể bổ sung Supabase Auth sau.
alter table kv_store enable row level security;

drop policy if exists "kv_select_all" on kv_store;
create policy "kv_select_all" on kv_store for select using (true);

drop policy if exists "kv_insert_all" on kv_store;
create policy "kv_insert_all" on kv_store for insert with check (true);

drop policy if exists "kv_update_all" on kv_store;
create policy "kv_update_all" on kv_store for update using (true);

-- Bật realtime cho bảng này để mọi người thấy dữ liệu cập nhật tức thời.
-- (Nếu lệnh dưới báo lỗi "already a member", bỏ qua — nghĩa là đã bật rồi.
--  Cách khác: vào Database > Replication > bật toggle cho bảng kv_store.)
alter publication supabase_realtime add table kv_store;
