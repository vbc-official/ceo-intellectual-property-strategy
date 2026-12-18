<#
.SYNOPSIS
PowerShell runner for standalone skill repository ceo-intellectual-property-strategy.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ceo-intellectual-property-strategy'
)

$ErrorActionPreference = 'Stop'
$SkillId = '499'
$SkillSlug = 'ceo-intellectual-property-strategy'
$RepoUrl = 'https://github.com/vbc-official/ceo-intellectual-property-strategy.git'

$RequiredInputs = @(
    @{ Field = 'Danh mục sản phẩm, thương hiệu & công nghệ'; Detail = 'Tên thương hiệu, logo, slogan, phần mềm/mã nguồn, thiết kế bao bì, công thức, tài liệu đào tạo.' },
    @{ Field = 'Hiện trạng văn bằng bảo hộ'; Detail = 'Các đơn đã nộp hoặc văn bằng đã cấp tại Cục SHTT / Cục Bản quyền tác giả (nếu có) và tên chủ sở hữu.' },
    @{ Field = 'Kế hoạch thị trường 3-5 năm'; Detail = 'Các nhóm sản phẩm mới sắp ra mắt và các quốc gia dự kiến xuất khẩu/mở rộng.' },
    @{ Field = 'Hợp đồng lao động & Thuê ngoài (Outsource)'; Detail = 'Các điều khoản về quyền sở hữu tác phẩm/sáng chế tạo ra trong quá trình làm việc.' }
)
$Checklist = @(
    'Bảng kiểm kê Tài sản trí tuệ (IP Inventory Register) kèm trạng thái pháp lý và chủ sở hữu.',
    'Lộ trình nộp đơn đăng ký Nhãn hiệu, Bản quyền tác giả, Sáng chế/Kiểu dáng ưu tiên.',
    'Bộ mẫu Thỏa thuận chuyển giao SHTT (IP Assignment) & Bảo mật (NDA) cho nhân viên/đối tác.',
    'Kế hoạch khai thác thương mại hóa SHTT (Licensing / Franchise / Định giá tài sản vô hình).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Xây dựng Chiến lược bảo vệ và thương mại hóa tài sản trí tuệ doanh nghiệp'
            Category = 'Chiến lược CEO, Quản trị & Khởi nghiệp'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
