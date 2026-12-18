# Xây dựng Chiến lược bảo vệ và thương mại hóa tài sản trí tuệ doanh nghiệp

> **Nhóm chuyên môn:** Chiến lược CEO, Quản trị & Khởi nghiệp | **Kho độc lập:** `vbc-official/ceo-intellectual-property-strategy` | **Giấy phép:** MIT

Hoạch định chiến lược Sở hữu trí tuệ (SHTT) toàn diện cho doanh nghiệp: kiểm kê tài sản vô hình (nhãn hiệu, bản quyền phần mềm, sáng chế, bí mật kinh doanh), đăng ký xác lập quyền đúng pháp nhân, phòng ngừa bị đánh cắp và khai thác thương mại hóa (licensing/nhượng quyền/góp vốn).

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Xây dựng Chiến lược bảo vệ và thương mại hóa tài sản trí tuệ doanh nghiệp** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp phát triển thương hiệu, phần mềm, công thức sản phẩm hoặc quy trình công nghệ riêng nhưng chưa đăng ký bảo hộ đầy đủ.
- Chuẩn bị gọi vốn hoặc xác nhận Startup ĐMST và cần chứng minh tài sản trí tuệ thuộc sở hữu hợp pháp của công ty.
- Phát hiện đối thủ sao chép nhãn hiệu, giao diện, nội dung hoặc lo ngại nhân sự nghỉ việc mang theo mã nguồn, danh sách khách hàng.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ceo-intellectual-property-strategy` để thực hiện: Xây dựng Chiến lược bảo vệ và thương mại hóa tài sản trí tuệ doanh nghiệp."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Xây dựng Chiến lược bảo vệ và thương mại hóa tài sản trí tuệ doanh nghiệp."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Xây dựng Chiến lược bảo vệ và thương mại hóa tài sản trí tuệ doanh nghiệp."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Sở hữu trí tuệ Việt Nam (hợp nhất sửa đổi, bổ sung năm 2022) và các Nghị định hướng dẫn.
- Bộ luật Lao động 2019 (điều khoản bảo vệ bí mật kinh doanh, bí mật công nghệ trong hợp đồng lao động).
- Hệ thống phân loại hàng hóa/dịch vụ Nice (đăng ký nhãn hiệu) và các điều ước quốc tế (Madrid, PCT nếu mở rộng ra nước ngoài).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Danh mục sản phẩm, thương hiệu & công nghệ** | Tên thương hiệu, logo, slogan, phần mềm/mã nguồn, thiết kế bao bì, công thức, tài liệu đào tạo. |
| **Hiện trạng văn bằng bảo hộ** | Các đơn đã nộp hoặc văn bằng đã cấp tại Cục SHTT / Cục Bản quyền tác giả (nếu có) và tên chủ sở hữu. |
| **Kế hoạch thị trường 3-5 năm** | Các nhóm sản phẩm mới sắp ra mắt và các quốc gia dự kiến xuất khẩu/mở rộng. |
| **Hợp đồng lao động & Thuê ngoài (Outsource)** | Các điều khoản về quyền sở hữu tác phẩm/sáng chế tạo ra trong quá trình làm việc. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Danh mục sản phẩm, thương hiệu & công nghệ": "<Tên thương hiệu, logo, slogan, phần mềm/mã nguồn>",
  "Hiện trạng văn bằng bảo hộ": "<Các đơn đã nộp hoặc văn bằng đã cấp tại Cục SHTT>",
  "Kế hoạch thị trường 3-5 năm": "<Các nhóm sản phẩm mới sắp ra mắt và các quốc gia>",
  "Hợp đồng lao động & Thuê ngoài (Outsource)": "<Các điều khoản về quyền sở hữu tác phẩm/sáng chế>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm kê toàn bộ Tài sản trí tuệ hiện hữu (IP Audit)
  - Lập danh sách 4 nhóm tài sản: (1) Nhãn hiệu & Tên miền, (2) Quyền tác giả (mã nguồn, thiết kế, nội dung, giáo trình), (3) Sáng chế / Giải pháp hữu ích / Kiểu dáng công nghiệp, (4) Bí mật kinh doanh (công thức, thuật toán, tệp khách hàng).
  - Kiểm tra xem quyền sở hữu hiện tại đang đứng tên Công ty hay cá nhân sáng lập/nhà thầu ngoài (Freelancer/Agency).

### Bước 2: Thiết lập hàng rào pháp lý và Chuyển giao quyền về Pháp nhân công ty
  - Ký thỏa thuận chuyển giao quyền sở hữu SHTT (IP Assignment) từ cá nhân sáng lập, nhân viên và bên thuê ngoài về Công ty.
  - Nộp đơn đăng ký bảo hộ ngay cho các tài sản cốt lõi (lưu ý nguyên tắc nộp đơn đầu tiên - First-to-File đối với Nhãn hiệu và Sáng chế tại Việt Nam).

### Bước 3: Bảo vệ Bí mật kinh doanh (Trade Secrets) bằng kỹ thuật và hợp đồng
  - Áp dụng quy trình phân quyền truy cập dữ liệu (Least Privilege), đánh dấu tài liệu mật và lưu nhật ký tải xuống đối với mã nguồn/công thức/dữ liệu khách hàng.
  - Ký Thỏa thuận bảo mật thông tin (NDA) và Điều khoản bảo vệ bí mật kinh doanh/công nghệ riêng biệt với nhân sự chủ chốt và đối tác.

### Bước 4: Giám sát vi phạm và Thực thi quyền SHTT
  - Thiết lập cơ chế rà soát định kỳ trên thị trường, sàn TMĐT và công báo SHTT để phát hiện sớm hành vi đăng ký trùng hoặc hàng giả/nhái.
  - Chuẩn bị quy trình xử lý vi phạm theo cấp độ: Thư cảnh báo (Cease & Desist Letter) -> Yêu cầu sàn TMĐT gỡ bỏ -> Thanh tra/Khởi kiện.

### Bước 5: Khai thác thương mại hóa tài sản trí tuệ (IP Monetization)
  - Định giá tài sản trí tuệ để sử dụng làm tài sản góp vốn, thế chấp vay vốn hoặc nâng định giá khi gọi vốn.
  - Xây dựng mô hình cấp phép sử dụng (Licensing), nhượng quyền thương mại (Franchise) hoặc chuyển nhượng công nghệ để tạo dòng doanh thu biên lợi nhuận cao.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc First-to-File: Tại Việt Nam, Nhãn hiệu và Sáng chế thuộc về người nộp đơn hợp lệ đầu tiên (không phải người dùng đầu tiên); chậm nộp đơn 1 ngày có thể mất trắng thương hiệu.
- Quy tắc 4 bước bảo vệ Bí mật kinh doanh: Để được pháp luật bảo hộ là Bí mật kinh doanh, thông tin phải (1) Không phổ biến, (2) Tạo lợi thế kinh doanh, và (3) Được chủ sở hữu áp dụng các biện pháp bảo mật thực tế.
- Kiểm tra Nhóm Nice (Nice Classification): Khi đăng ký nhãn hiệu phải bao phủ đủ nhóm ngành nghề hiện tại VÀ nhóm ngành dự kiến mở rộng trong 3 năm tới.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Thuê Agency thiết kế logo hoặc Freelancer viết code nhưng hợp đồng không ghi rõ chuyển giao quyền sở hữu, dẫn đến tranh chấp bản quyền khi công ty lớn mạnh.
- [!] Công bố công khai sáng chế/giải pháp kỹ thuật ra thị trường hoặc báo chí trước khi nộp đơn đăng ký sáng chế, làm mất tính mới và không thể bảo hộ được nữa.
- [!] Đăng ký tên doanh nghiệp tại Sở KH&ĐT và nghĩ rằng tên đó tự động được bảo hộ như Nhãn hiệu độc quyền.

### Checklist đầu ra bắt buộc
- [ ] Bảng kiểm kê Tài sản trí tuệ (IP Inventory Register) kèm trạng thái pháp lý và chủ sở hữu.
- [ ] Lộ trình nộp đơn đăng ký Nhãn hiệu, Bản quyền tác giả, Sáng chế/Kiểu dáng ưu tiên.
- [ ] Bộ mẫu Thỏa thuận chuyển giao SHTT (IP Assignment) & Bảo mật (NDA) cho nhân viên/đối tác.
- [ ] Kế hoạch khai thác thương mại hóa SHTT (Licensing / Franchise / Định giá tài sản vô hình).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ceo-intellectual-property-strategy.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ceo-intellectual-property-strategy` (Windows) hoặc `~/.gemini/config/plugins/ceo-intellectual-property-strategy` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ceo-intellectual-property-strategy/` vào `.agents/skills/ceo-intellectual-property-strategy` hoặc `.claude/skills/ceo-intellectual-property-strategy`.

### Cấu trúc tệp trong Repository
```text
ceo-intellectual-property-strategy/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ceo-intellectual-property-strategy/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
