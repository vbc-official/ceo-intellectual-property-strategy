import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
