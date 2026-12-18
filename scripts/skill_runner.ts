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
