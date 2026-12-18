#!/usr/bin/env python3
"""Python runner and input validator for pmg-jobs-to-be-done-jtbd-canvas."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "255",
  "slug": "pmg-jobs-to-be-done-jtbd-canvas",
  "title": "Mapping Functional, Social, and Emotional Jobs-to-Be-Done (JTBD)",
  "description": "Constructs a structured Jobs-to-Be-Done (JTBD) canvas and Forces of Progress analysis to uncover why customers hire or fire a product across functional, emotional, and social dimensions.",
  "category": "Product Management & Agile",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Customer Segment & Trigger Event",
      "detail": "Who is experiencing the struggle and what specific event triggers the search for a new solution."
    },
    {
      "field": "Qualitative Interview or Support Data",
      "detail": "Recent win/loss notes, onboarding interviews, or churn feedback describing switching moments."
    },
    {
      "field": "Current Alternatives Hired",
      "detail": "Tools, manual processes, or workarounds users rely on today."
    },
    {
      "field": "Product Scope",
      "detail": "Whether the canvas covers the whole product or a specific workflow module."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Define the Core Job Statement",
      "actions": [
        "Write the job in strict format: 'When [situation/trigger], I want to [motivation/progress], so I can [expected outcome].'",
        "Verify the statement is solution-agnostic (mentions zero UI features or specific technologies)."
      ]
    },
    {
      "stepTitle": "Map Functional, Emotional, and Social Dimensions",
      "actions": [
        "Break the functional job into sequential job steps (Define, Locate, Prepare, Execute, Monitor, Conclude).",
        "Document emotional jobs (e.g., feel confident before a board meeting) and social jobs (e.g., look data-driven to peers)."
      ]
    },
    {
      "stepTitle": "Analyze the Four Forces of Progress",
      "actions": [
        "Catalog Push of the current situation (pain, delays, errors) and Pull of the new solution (speed, clarity).",
        "Catalog Anxiety of the new solution (migration risk, learning curve) and Habit of the present (sunk cost, muscle memory)."
      ]
    },
    {
      "stepTitle": "Score Desired Outcomes for Opportunity",
      "actions": [
        "List measurable desired outcome statements (e.g., 'Minimize the time it takes to reconcile X').",
        "Identify high-importance, low-satisfaction outcomes as primary product innovation targets."
      ]
    },
    {
      "stepTitle": "Translate Insights into Product & GTM Actions",
      "actions": [
        "Map top anxieties to onboarding or migration features needed to lower switching friction.",
        "Align landing page copy and sales narratives to the exact Push triggers and Pull outcomes."
      ]
    }
  ],
  "rules": [
    "Job Statement Syntax: `When [circumstance], I want to [action/progress], so I can [desired outcome]` - never embed the product name.",
    "Switching Threshold: `Switching occurs when (Push + Pull) > (Anxiety + Habit)`.",
    "Outcome Statement Format: `[Direction: Minimize/Increase] + [Metric: time/likelihood/number] + [Object of control] + [Contextual clarifier]`.",
    "Competitive Lens: Always include 'do nothing' and 'spreadsheet/manual process' in the alternatives comparison."
  ],
  "pitfalls": [
    "Writing disguised feature requests as jobs ('When I'm in the app, I want a dark mode button').",
    "Ignoring emotional and social jobs, which often drive B2B buying decisions more than functional checklists.",
    "Overlooking Habit and Anxiety, causing teams to build more Pull features when onboarding migration is the real blocker.",
    "Using broad static personas ('Marketing Mary, 32') instead of situational triggers."
  ],
  "checklist": [
    "Solution-agnostic JTBD Core Job Statement and sequential Job Map.",
    "Functional, Emotional, and Social job breakdown table.",
    "Four Forces of Progress diagram/table (Push, Pull, Anxiety, Habit) with mitigation actions.",
    "Prioritized list of underserved desired outcomes linked to roadmap or onboarding initiatives."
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
