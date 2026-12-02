import { createAdminClient } from "@/lib/supabase/admin";

/** The placeholder the grade import stores for a part that has no mark yet. */
const PLACEHOLDER = "(لم تظهر بعد)";

/**
 * Maximum mark for each uploaded part, taken from the printed exam sheet:
 * شفوي 10, منتصف الفصل 10, عملي 20, أعمال سنة 20.
 * Only the parts a student actually has a mark for count toward their maximum,
 * so a subject with one uploaded part is not penalised for the rest.
 */
const PART_MAX = [10, 10, 20, 20];

export interface SubjectRank {
  subject_slug: string;
  position: number;
  ranked_students: number;
  total_marks: number;
  percentage: number;
}

export interface OverallRank {
  position: number;
  ranked_students: number;
  average_percentage: number;
  subjects_counted: number;
}

export interface StudentRanks {
  subjects: SubjectRank[];
  overall: OverallRank | null;
}

function parseMark(value: string | null | undefined): number | null {
  if (!value) return null;
  const text = String(value).trim();
  if (!text || text === PLACEHOLDER) return null;
  const western = text.replace(/[٠-٩]/g, (d) => String("٠١٢٣٤٥٦٧٨٩".indexOf(d)));
  const cleaned = western.replace(/[^\d.]/g, "");
  if (!cleaned) return null;
  const num = Number(cleaned);
  return Number.isFinite(num) ? num : null;
}

/** Competition ranking: equal values share a position, the next one skips ahead (1,1,1,1,5). */
function rankOf(sortedValues: number[], value: number): number {
  let greater = 0;
  for (const current of sortedValues) {
    if (current > value) greater++;
    else break;
  }
  return greater + 1;
}

interface Row {
  student_code: string;
  subject_slug: string;
  sum: number;
  max: number;
}

/**
 * Ranks for one student, computed read-only from the grade records already on the
 * site. Per subject: the sum of the student's uploaded marks against every student
 * who has any mark in that subject. Overall: the average percentage across the
 * subjects the student has marks in, so a student with two subjects cannot outrank
 * one with five just by having fewer.
 */
export async function getStudentRanks(studentCode: string): Promise<StudentRanks> {
  if (!studentCode) return { subjects: [], overall: null };

  try {
    const admin = createAdminClient();
    const { data, error } = await admin
      .from("subject_grade_records")
      .select("student_code, grade_part_1, grade_part_2, grade_part_3, grade_part_4, grade_subjects(slug)")
      .limit(20000);

    if (error || !data) return { subjects: [], overall: null };

    const rows: Row[] = [];
    for (const record of data as Array<Record<string, unknown>>) {
      const subject = record.grade_subjects as { slug?: string } | null;
      const slug = subject?.slug;
      if (!slug) continue;

      const parts = [record.grade_part_1, record.grade_part_2, record.grade_part_3, record.grade_part_4];
      let sum = 0;
      let max = 0;
      let hasMark = false;
      parts.forEach((raw, index) => {
        const mark = parseMark(raw as string | null);
        if (mark === null) return;
        hasMark = true;
        sum += mark;
        max += PART_MAX[index];
      });

      if (!hasMark) continue; // no uploaded mark: not ranked in this subject at all
      rows.push({ student_code: String(record.student_code), subject_slug: slug, sum, max });
    }

    const bySubject = new Map<string, Row[]>();
    for (const row of rows) {
      const list = bySubject.get(row.subject_slug) || [];
      list.push(row);
      bySubject.set(row.subject_slug, list);
    }

    const subjects: SubjectRank[] = [];
    const percentagesByStudent = new Map<string, number[]>();

    for (const [slug, list] of bySubject) {
      const sums = list.map((r) => r.sum).sort((a, b) => b - a);
      const mine = list.find((r) => r.student_code === studentCode);
      if (mine) {
        subjects.push({
          subject_slug: slug,
          position: rankOf(sums, mine.sum),
          ranked_students: list.length,
          total_marks: mine.sum,
          percentage: mine.max > 0 ? Math.round((mine.sum / mine.max) * 1000) / 10 : 0,
        });
      }
      for (const r of list) {
        const pct = r.max > 0 ? (r.sum / r.max) * 100 : 0;
        const arr = percentagesByStudent.get(r.student_code) || [];
        arr.push(pct);
        percentagesByStudent.set(r.student_code, arr);
      }
    }

    const averages = [...percentagesByStudent.entries()].map(([code, pcts]) => ({
      code,
      average: pcts.reduce((a, b) => a + b, 0) / pcts.length,
      count: pcts.length,
    }));
    const sortedAverages = averages.map((a) => a.average).sort((a, b) => b - a);
    const mineOverall = averages.find((a) => a.code === studentCode);

    const overall: OverallRank | null = mineOverall
      ? {
          position: rankOf(sortedAverages, mineOverall.average),
          ranked_students: averages.length,
          average_percentage: Math.round(mineOverall.average * 10) / 10,
          subjects_counted: mineOverall.count,
        }
      : null;

    return { subjects, overall };
  } catch {
    // Ranking is a bonus: never break the grades page because of it.
    return { subjects: [], overall: null };
  }
}
