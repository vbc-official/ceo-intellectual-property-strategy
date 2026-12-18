#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="499"
SKILL_SLUG="ceo-intellectual-property-strategy"
REPO_URL="https://github.com/vbc-official/ceo-intellectual-property-strategy.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Danh mục sản phẩm, thương hiệu & công nghệ" "Tên thương hiệu, logo, slogan, phần mềm/mã nguồn, thiết kế bao bì, công thức, tài liệu đào tạo."
  printf '  - %s: %s\n' "Hiện trạng văn bằng bảo hộ" "Các đơn đã nộp hoặc văn bằng đã cấp tại Cục SHTT / Cục Bản quyền tác giả (nếu có) và tên chủ sở hữu."
  printf '  - %s: %s\n' "Kế hoạch thị trường 3-5 năm" "Các nhóm sản phẩm mới sắp ra mắt và các quốc gia dự kiến xuất khẩu/mở rộng."
  printf '  - %s: %s\n' "Hợp đồng lao động & Thuê ngoài (Outsource)" "Các điều khoản về quyền sở hữu tác phẩm/sáng chế tạo ra trong quá trình làm việc."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng kiểm kê Tài sản trí tuệ (IP Inventory Register) kèm trạng thái pháp lý và chủ sở hữu."
  printf '%s\n' "2. [ ] Lộ trình nộp đơn đăng ký Nhãn hiệu, Bản quyền tác giả, Sáng chế/Kiểu dáng ưu tiên."
  printf '%s\n' "3. [ ] Bộ mẫu Thỏa thuận chuyển giao SHTT (IP Assignment) & Bảo mật (NDA) cho nhân viên/đối tác."
  printf '%s\n' "4. [ ] Kế hoạch khai thác thương mại hóa SHTT (Licensing / Franchise / Định giá tài sản vô hình)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm kê toàn bộ Tài sản trí tuệ hiện hữu (IP Audit)"
  printf '   - %s\n' "Lập danh sách 4 nhóm tài sản: (1) Nhãn hiệu & Tên miền, (2) Quyền tác giả (mã nguồn, thiết kế, nội dung, giáo trình), (3) Sáng chế / Giải pháp hữu ích / Kiểu dáng công nghiệp, (4) Bí mật kinh doanh (công thức, thuật toán, tệp khách hàng)."
  printf '   - %s\n' "Kiểm tra xem quyền sở hữu hiện tại đang đứng tên Công ty hay cá nhân sáng lập/nhà thầu ngoài (Freelancer/Agency)."
  printf '%s\n' "2. Thiết lập hàng rào pháp lý và Chuyển giao quyền về Pháp nhân công ty"
  printf '   - %s\n' "Ký thỏa thuận chuyển giao quyền sở hữu SHTT (IP Assignment) từ cá nhân sáng lập, nhân viên và bên thuê ngoài về Công ty."
  printf '   - %s\n' "Nộp đơn đăng ký bảo hộ ngay cho các tài sản cốt lõi (lưu ý nguyên tắc nộp đơn đầu tiên - First-to-File đối với Nhãn hiệu và Sáng chế tại Việt Nam)."
  printf '%s\n' "3. Bảo vệ Bí mật kinh doanh (Trade Secrets) bằng kỹ thuật và hợp đồng"
  printf '   - %s\n' "Áp dụng quy trình phân quyền truy cập dữ liệu (Least Privilege), đánh dấu tài liệu mật và lưu nhật ký tải xuống đối với mã nguồn/công thức/dữ liệu khách hàng."
  printf '   - %s\n' "Ký Thỏa thuận bảo mật thông tin (NDA) và Điều khoản bảo vệ bí mật kinh doanh/công nghệ riêng biệt với nhân sự chủ chốt và đối tác."
  printf '%s\n' "4. Giám sát vi phạm và Thực thi quyền SHTT"
  printf '   - %s\n' "Thiết lập cơ chế rà soát định kỳ trên thị trường, sàn TMĐT và công báo SHTT để phát hiện sớm hành vi đăng ký trùng hoặc hàng giả/nhái."
  printf '   - %s\n' "Chuẩn bị quy trình xử lý vi phạm theo cấp độ: Thư cảnh báo (Cease & Desist Letter) -> Yêu cầu sàn TMĐT gỡ bỏ -> Thanh tra/Khởi kiện."
  printf '%s\n' "5. Khai thác thương mại hóa tài sản trí tuệ (IP Monetization)"
  printf '   - %s\n' "Định giá tài sản trí tuệ để sử dụng làm tài sản góp vốn, thế chấp vay vốn hoặc nâng định giá khi gọi vốn."
  printf '   - %s\n' "Xây dựng mô hình cấp phép sử dụng (Licensing), nhượng quyền thương mại (Franchise) hoặc chuyển nhượng công nghệ để tạo dòng doanh thu biên lợi nhuận cao."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Nguyên tắc First-to-File: Tại Việt Nam, Nhãn hiệu và Sáng chế thuộc về người nộp đơn hợp lệ đầu tiên (không phải người dùng đầu tiên); chậm nộp đơn 1 ngày có thể mất trắng thương hiệu."
  printf '  * %s\n' "Quy tắc 4 bước bảo vệ Bí mật kinh doanh: Để được pháp luật bảo hộ là Bí mật kinh doanh, thông tin phải (1) Không phổ biến, (2) Tạo lợi thế kinh doanh, và (3) Được chủ sở hữu áp dụng các biện pháp bảo mật thực tế."
  printf '  * %s\n' "Kiểm tra Nhóm Nice (Nice Classification): Khi đăng ký nhãn hiệu phải bao phủ đủ nhóm ngành nghề hiện tại VÀ nhóm ngành dự kiến mở rộng trong 3 năm tới."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
