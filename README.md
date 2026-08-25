# Kiểm soát Thi công — 28 Villa Phan Thổ

Web app quản lý chi phí, vật tư, kho, giao khoán, tiến độ, nhân sự & trợ lý AI.
Dữ liệu dùng chung cho cả nhóm, cập nhật tức thời (realtime).

Bộ công nghệ: **React + Vite** (giao diện) · **Supabase** (database dùng chung, miễn phí) · **Vercel** (host web, miễn phí).

---

## Tổng quan các bước

1. Tạo project Supabase (database) → 5 phút
2. Tạo repo GitHub và đưa code lên → 5 phút
3. Deploy lên Vercel, gắn Supabase → 5 phút
4. (Tuỳ chọn) Bật trợ lý AI bằng Anthropic API key → 2 phút

Không cần cài gì trên máy tính — làm hoàn toàn qua trình duyệt.

---

## Bước 1 — Tạo database trên Supabase (miễn phí)

1. Vào **https://supabase.com** → **Start your project** → đăng nhập bằng GitHub hoặc email.
2. Bấm **New project**:
   - Đặt tên project (vd: `kiem-soat-thi-cong`)
   - Đặt mật khẩu database (lưu lại, ít dùng tới)
   - Chọn Region gần Việt Nam nhất (vd: Singapore)
   - Bấm **Create new project**, đợi ~1-2 phút để khởi tạo.
3. Vào menu **SQL Editor** (bên trái) → **New query**.
4. Mở file **`supabase_schema.sql`** (trong bộ code này), copy toàn bộ nội dung, dán vào ô query → bấm **Run**.
   - Bước này tạo bảng `kv_store` để lưu toàn bộ dữ liệu app (vật tư, kho, giao khoán, tiến độ, nhân sự, báo cáo).
5. Vào menu **Project Settings** (biểu tượng bánh răng) → **API**.
   - Copy **Project URL** → đây là `VITE_SUPABASE_URL`
   - Copy **anon public key** → đây là `VITE_SUPABASE_ANON_KEY`
   - Giữ lại 2 giá trị này, sẽ dùng ở Bước 3.

---

## Bước 2 — Đưa code lên GitHub

1. Vào **https://github.com** → tạo tài khoản nếu chưa có → bấm **New repository**.
   - Đặt tên (vd: `kiem-soat-thi-cong`) → chọn **Private** (khuyến nghị) → **Create repository**.
2. Cách đơn giản nhất (không cần cài Git): trên trang repo vừa tạo, bấm **uploading an existing file**, sau đó **kéo thả toàn bộ các file/folder trong bộ code này vào** (giữ nguyên cấu trúc thư mục `src/`, `api/`), rồi bấm **Commit changes**.
   - *Lưu ý:* không upload file `.env` (file này không có trong bộ code gửi bạn, chỉ có `.env.example` — đúng như vậy, không cần lo).

---

## Bước 3 — Deploy lên Vercel (miễn phí)

1. Vào **https://vercel.com** → **Sign up** → chọn **Continue with GitHub** (để Vercel thấy repo bạn vừa tạo).
2. Bấm **Add New... → Project** → chọn repo `kiem-soat-thi-cong` vừa tạo → **Import**.
3. Ở phần **Environment Variables**, thêm 3 biến:

   | Name | Value |
   |---|---|
   | `VITE_SUPABASE_URL` | (Project URL đã copy ở Bước 1) |
   | `VITE_SUPABASE_ANON_KEY` | (anon public key đã copy ở Bước 1) |
   | `ANTHROPIC_API_KEY` | (tuỳ chọn — xem Bước 4, có thể thêm sau) |

4. Bấm **Deploy**. Đợi ~1-2 phút, Vercel sẽ đưa cho bạn một link dạng `https://kiem-soat-thi-cong.vercel.app` — đây chính là web app, gửi link này cho cả nhóm dùng chung.

Từ giờ, mỗi khi bạn sửa code và cập nhật lên GitHub, Vercel sẽ **tự động deploy lại** — không cần làm lại các bước trên.

---

## Bước 4 — (Tuỳ chọn) Bật trợ lý AI

Tính năng "Trợ lý AI" cần một Anthropic API key riêng (có tính phí theo lượng dùng, nhưng rất rẻ cho việc hỏi đáp nội bộ, khoảng vài trăm đồng/lượt hỏi):

1. Vào **https://console.anthropic.com** → đăng ký tài khoản → mục **Settings → API Keys** → **Create Key**.
2. Copy key (dạng `sk-ant-...`).
3. Vào Vercel → Project → **Settings → Environment Variables** → thêm biến `ANTHROPIC_API_KEY` với giá trị vừa copy → **Save**.
4. Vào tab **Deployments** → bấm **Redeploy** ở bản deploy mới nhất để áp dụng key mới.

Nếu không cấu hình bước này, toàn bộ app vẫn hoạt động bình thường — chỉ riêng tab "Trợ lý AI" sẽ báo lỗi khi hỏi.

---

## Lưu ý quan trọng

- **Bảo mật:** ai có link web đều xem/sửa được dữ liệu (không có màn hình đăng nhập riêng từng người). Phù hợp cho nhóm nội bộ tin cậy lẫn nhau. Chỉ chia sẻ link trong nhóm dự án, không đăng công khai. Nếu sau này cần phân quyền (vd: chỉ chỉ huy trưởng được sửa giá, nhân viên chỉ xem), báo lại để bổ sung đăng nhập qua Supabase Auth.
- **Dữ liệu ban đầu:** app đã có sẵn danh sách công việc (từ sheet WBS), vật tư (từ THVT/DONGIA), giao khoán (từ sheet KHOAN) trích từ file Excel gốc bạn cung cấp.
- **Chi phí vận hành:** Supabase và Vercel đều có gói miễn phí đủ dùng cho một nhóm dự án nhỏ/vừa. Chỉ riêng Anthropic API (trợ lý AI) tính phí theo lượt dùng thực tế.
- **Chạy thử trên máy trước khi deploy (tuỳ chọn, cần cài Node.js):**
  ```bash
  npm install
  cp .env.example .env   # rồi điền VITE_SUPABASE_URL, VITE_SUPABASE_ANON_KEY
  npm run dev
  ```
