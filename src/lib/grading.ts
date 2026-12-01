/** Deterministic grading for the quiz bank.
 *
 * Choice questions (mcq / true_false) are graded by comparing the picked
 * option with the stored answer. Code and essay questions carry a rubric:
 * a list of checks, each one a regex with a weight. The score is the share
 * of weights the answer satisfies, so grading is repeatable and never
 * depends on a model.
 */

import type { QuizQuestionKind, QuizRubricCheck } from "@/lib/types";

export const PASS_MARK = 70;

export interface RubricCheckResult {
  label: string;
  weight: number;
  ok: boolean;
}

export interface RubricGrade {
  score: number;
  passed: boolean;
  checks: RubricCheckResult[];
}

export function isChoiceKind(kind: QuizQuestionKind): boolean {
  return kind === "mcq" || kind === "true_false";
}

export function isCodeKind(kind: QuizQuestionKind): boolean {
  return kind === "fix_code" || kind === "write_code";
}

export function gradeWithRubric(
  answer: string | undefined | null,
  rubric: QuizRubricCheck[] | null | undefined
): RubricGrade | null {
  if (!rubric || rubric.length === 0) return null;

  const text = answer ?? "";
  let earned = 0;
  let total = 0;

  const checks = rubric.map((item) => {
    total += item.weight;
    let matched = false;
    try {
      matched = new RegExp(item.check, "im").test(text);
    } catch {
      matched = false;
    }
    const ok = item.negate ? !matched : matched;
    if (ok) earned += item.weight;
    return { label: item.label, weight: item.weight, ok };
  });

  const score = total === 0 ? 0 : Math.round((earned / total) * 100);
  return { score, passed: score >= PASS_MARK, checks };
}

export const KIND_LABEL: Record<QuizQuestionKind, string> = {
  mcq: "اختيار من متعدد",
  true_false: "صح / غلط",
  fix_code: "صحّح الكود",
  write_code: "اكتب كود",
  essay: "علّل",
};
