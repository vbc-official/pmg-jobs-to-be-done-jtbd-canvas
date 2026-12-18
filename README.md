# Mapping Functional, Social, and Emotional Jobs-to-Be-Done (JTBD) (Lập bản đồ Jobs-to-Be-Done (JTBD) về công năng, xã hội và cảm xúc)

> **Category / Danh mục:** Product Management & Agile | **Repository:** `vbc-official/pmg-jobs-to-be-done-jtbd-canvas` | **License:** MIT

- **EN:** Constructs a structured Jobs-to-Be-Done (JTBD) canvas and Forces of Progress analysis to uncover why customers hire or fire a product across functional, emotional, and social dimensions.
- **VI:** **Lập bản đồ Jobs-to-Be-Done (JTBD) về công năng, xã hội và cảm xúc** - Xây dựng khung Jobs-to-Be-Done (JTBD) và phân tích Forces of Progress nhằm khám phá lý do thực sự khiến khách hàng chọn dùng hoặc từ bỏ sản phẩm ở cả ba khía cạnh công năng, cảm xúc và xã hội.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Mapping Functional, Social, and Emotional Jobs-to-Be-Done (JTBD)** (**Lập bản đồ Jobs-to-Be-Done (JTBD) về công năng, xã hội và cảm xúc**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Reframing a product strategy around customer progress rather than demographic personas or feature lists.
- Understanding why users switch from competitors or stick with clunky manual spreadsheets.
- Aligning product positioning, onboarding, and messaging around the exact struggling moment.
- Identifying underserved outcomes where competitors fail to deliver speed, confidence, or status.

**Sample Prompts (EN / VI):**
- *"Use `pmg-jobs-to-be-done-jtbd-canvas` to execute Mapping Functional, Social, and Emotional Jobs-to-Be-Done (JTBD) for my current project."*
- *"Áp dụng skill `pmg-jobs-to-be-done-jtbd-canvas` (Lập bản đồ Jobs-to-Be-Done (JTBD) về công năng, xã hội và cảm xúc) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Mapping Functional, Social, and Emotional Jobs-to-Be-Done (JTBD)."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Customers do not buy products; they hire them to make progress in a specific struggling circumstance.
- Every job has three dimensions: Functional (the practical task), Emotional (how they want to feel), and Social (how they want to be perceived).
- Switching happens only when Push + Pull exceeds Anxiety + Habit (the Four Forces of Progress).
- True competitors are anything hired for the same job, including spreadsheets, agencies, or doing nothing.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Customer Segment & Trigger Event** | Who is experiencing the struggle and what specific event triggers the search for a new solution. |
| **Qualitative Interview or Support Data** | Recent win/loss notes, onboarding interviews, or churn feedback describing switching moments. |
| **Current Alternatives Hired** | Tools, manual processes, or workarounds users rely on today. |
| **Product Scope** | Whether the canvas covers the whole product or a specific workflow module. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Customer Segment & Trigger Event": "<Who is experiencing the struggle and what specif>",
  "Qualitative Interview or Support Data": "<Recent win/loss notes, onboarding interviews, or>",
  "Current Alternatives Hired": "<Tools, manual processes, or workarounds users re>",
  "Product Scope": "<Whether the canvas covers the whole product or a>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Define the Core Job Statement
  - Write the job in strict format: 'When [situation/trigger], I want to [motivation/progress], so I can [expected outcome].'
  - Verify the statement is solution-agnostic (mentions zero UI features or specific technologies).

### Step 2: Map Functional, Emotional, and Social Dimensions
  - Break the functional job into sequential job steps (Define, Locate, Prepare, Execute, Monitor, Conclude).
  - Document emotional jobs (e.g., feel confident before a board meeting) and social jobs (e.g., look data-driven to peers).

### Step 3: Analyze the Four Forces of Progress
  - Catalog Push of the current situation (pain, delays, errors) and Pull of the new solution (speed, clarity).
  - Catalog Anxiety of the new solution (migration risk, learning curve) and Habit of the present (sunk cost, muscle memory).

### Step 4: Score Desired Outcomes for Opportunity
  - List measurable desired outcome statements (e.g., 'Minimize the time it takes to reconcile X').
  - Identify high-importance, low-satisfaction outcomes as primary product innovation targets.

### Step 5: Translate Insights into Product & GTM Actions
  - Map top anxieties to onboarding or migration features needed to lower switching friction.
  - Align landing page copy and sales narratives to the exact Push triggers and Pull outcomes.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Job Statement Syntax: `When [circumstance], I want to [action/progress], so I can [desired outcome]` - never embed the product name.
- Switching Threshold: `Switching occurs when (Push + Pull) > (Anxiety + Habit)`.
- Outcome Statement Format: `[Direction: Minimize/Increase] + [Metric: time/likelihood/number] + [Object of control] + [Contextual clarifier]`.
- Competitive Lens: Always include 'do nothing' and 'spreadsheet/manual process' in the alternatives comparison.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Writing disguised feature requests as jobs ('When I'm in the app, I want a dark mode button').
- [!] Ignoring emotional and social jobs, which often drive B2B buying decisions more than functional checklists.
- [!] Overlooking Habit and Anxiety, causing teams to build more Pull features when onboarding migration is the real blocker.
- [!] Using broad static personas ('Marketing Mary, 32') instead of situational triggers.

### Verification Checklist
- [ ] Solution-agnostic JTBD Core Job Statement and sequential Job Map.
- [ ] Functional, Emotional, and Social job breakdown table.
- [ ] Four Forces of Progress diagram/table (Push, Pull, Anxiety, Habit) with mitigation actions.
- [ ] Prioritized list of underserved desired outcomes linked to roadmap or onboarding initiatives.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/pmg-jobs-to-be-done-jtbd-canvas.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\pmg-jobs-to-be-done-jtbd-canvas` (Windows) or `~/.gemini/config/plugins/pmg-jobs-to-be-done-jtbd-canvas` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/pmg-jobs-to-be-done-jtbd-canvas/` into `.agents/skills/pmg-jobs-to-be-done-jtbd-canvas` or `.claude/skills/pmg-jobs-to-be-done-jtbd-canvas`.

### Repository Layout / Cấu trúc tệp
```text
pmg-jobs-to-be-done-jtbd-canvas/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/pmg-jobs-to-be-done-jtbd-canvas/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
