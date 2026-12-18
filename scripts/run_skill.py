#!/usr/bin/env python3
"""Python runner and input validator for ceo-intellectual-property-strategy."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "499",
  "slug": "ceo-intellectual-property-strategy",
  "title": "Xây dựng Chiến lược bảo vệ và thương mại hóa tài sản trí tuệ doanh nghiệp",
  "description": "Hoạch định chiến lược Sở hữu trí tuệ (SHTT) toàn diện cho doanh nghiệp: kiểm kê tài sản vô hình (nhãn hiệu, bản quyền phần mềm, sáng chế, bí mật kinh doanh), đăng ký xác lập quyền đúng pháp nhân, phòng ngừa bị đánh cắp và khai thác thương mại hóa (licensing/nhượng quyền/góp vốn).",
  "category": "Chiến lược CEO, Quản trị & Khởi nghiệp",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Danh mục sản phẩm, thương hiệu & công nghệ",
      "detail": "Tên thương hiệu, logo, slogan, phần mềm/mã nguồn, thiết kế bao bì, công thức, tài liệu đào tạo."
    },
    {
      "field": "Hiện trạng văn bằng bảo hộ",
      "detail": "Các đơn đã nộp hoặc văn bằng đã cấp tại Cục SHTT / Cục Bản quyền tác giả (nếu có) và tên chủ sở hữu."
    },
    {
      "field": "Kế hoạch thị trường 3-5 năm",
      "detail": "Các nhóm sản phẩm mới sắp ra mắt và các quốc gia dự kiến xuất khẩu/mở rộng."
    },
    {
      "field": "Hợp đồng lao động & Thuê ngoài (Outsource)",
      "detail": "Các điều khoản về quyền sở hữu tác phẩm/sáng chế tạo ra trong quá trình làm việc."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm kê toàn bộ Tài sản trí tuệ hiện hữu (IP Audit)",
      "actions": [
        "Lập danh sách 4 nhóm tài sản: (1) Nhãn hiệu & Tên miền, (2) Quyền tác giả (mã nguồn, thiết kế, nội dung, giáo trình), (3) Sáng chế / Giải pháp hữu ích / Kiểu dáng công nghiệp, (4) Bí mật kinh doanh (công thức, thuật toán, tệp khách hàng).",
        "Kiểm tra xem quyền sở hữu hiện tại đang đứng tên Công ty hay cá nhân sáng lập/nhà thầu ngoài (Freelancer/Agency)."
      ]
    },
    {
      "stepTitle": "Thiết lập hàng rào pháp lý và Chuyển giao quyền về Pháp nhân công ty",
      "actions": [
        "Ký thỏa thuận chuyển giao quyền sở hữu SHTT (IP Assignment) từ cá nhân sáng lập, nhân viên và bên thuê ngoài về Công ty.",
        "Nộp đơn đăng ký bảo hộ ngay cho các tài sản cốt lõi (lưu ý nguyên tắc nộp đơn đầu tiên - First-to-File đối với Nhãn hiệu và Sáng chế tại Việt Nam)."
      ]
    },
    {
      "stepTitle": "Bảo vệ Bí mật kinh doanh (Trade Secrets) bằng kỹ thuật và hợp đồng",
      "actions": [
        "Áp dụng quy trình phân quyền truy cập dữ liệu (Least Privilege), đánh dấu tài liệu mật và lưu nhật ký tải xuống đối với mã nguồn/công thức/dữ liệu khách hàng.",
        "Ký Thỏa thuận bảo mật thông tin (NDA) và Điều khoản bảo vệ bí mật kinh doanh/công nghệ riêng biệt với nhân sự chủ chốt và đối tác."
      ]
    },
    {
      "stepTitle": "Giám sát vi phạm và Thực thi quyền SHTT",
      "actions": [
        "Thiết lập cơ chế rà soát định kỳ trên thị trường, sàn TMĐT và công báo SHTT để phát hiện sớm hành vi đăng ký trùng hoặc hàng giả/nhái.",
        "Chuẩn bị quy trình xử lý vi phạm theo cấp độ: Thư cảnh báo (Cease & Desist Letter) -> Yêu cầu sàn TMĐT gỡ bỏ -> Thanh tra/Khởi kiện."
      ]
    },
    {
      "stepTitle": "Khai thác thương mại hóa tài sản trí tuệ (IP Monetization)",
      "actions": [
        "Định giá tài sản trí tuệ để sử dụng làm tài sản góp vốn, thế chấp vay vốn hoặc nâng định giá khi gọi vốn.",
        "Xây dựng mô hình cấp phép sử dụng (Licensing), nhượng quyền thương mại (Franchise) hoặc chuyển nhượng công nghệ để tạo dòng doanh thu biên lợi nhuận cao."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc First-to-File: Tại Việt Nam, Nhãn hiệu và Sáng chế thuộc về người nộp đơn hợp lệ đầu tiên (không phải người dùng đầu tiên); chậm nộp đơn 1 ngày có thể mất trắng thương hiệu.",
    "Quy tắc 4 bước bảo vệ Bí mật kinh doanh: Để được pháp luật bảo hộ là Bí mật kinh doanh, thông tin phải (1) Không phổ biến, (2) Tạo lợi thế kinh doanh, và (3) Được chủ sở hữu áp dụng các biện pháp bảo mật thực tế.",
    "Kiểm tra Nhóm Nice (Nice Classification): Khi đăng ký nhãn hiệu phải bao phủ đủ nhóm ngành nghề hiện tại VÀ nhóm ngành dự kiến mở rộng trong 3 năm tới."
  ],
  "pitfalls": [
    "Thuê Agency thiết kế logo hoặc Freelancer viết code nhưng hợp đồng không ghi rõ chuyển giao quyền sở hữu, dẫn đến tranh chấp bản quyền khi công ty lớn mạnh.",
    "Công bố công khai sáng chế/giải pháp kỹ thuật ra thị trường hoặc báo chí trước khi nộp đơn đăng ký sáng chế, làm mất tính mới và không thể bảo hộ được nữa.",
    "Đăng ký tên doanh nghiệp tại Sở KH&ĐT và nghĩ rằng tên đó tự động được bảo hộ như Nhãn hiệu độc quyền."
  ],
  "checklist": [
    "Bảng kiểm kê Tài sản trí tuệ (IP Inventory Register) kèm trạng thái pháp lý và chủ sở hữu.",
    "Lộ trình nộp đơn đăng ký Nhãn hiệu, Bản quyền tác giả, Sáng chế/Kiểu dáng ưu tiên.",
    "Bộ mẫu Thỏa thuận chuyển giao SHTT (IP Assignment) & Bảo mật (NDA) cho nhân viên/đối tác.",
    "Kế hoạch khai thác thương mại hóa SHTT (Licensing / Franchise / Định giá tài sản vô hình)."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
