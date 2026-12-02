export type UserRole = "admin" | "user";

export interface Profile {
  id: string;
  full_name: string;
  role: UserRole;
  avatar_url: string | null;
  is_active: boolean;
  created_at: string;
  updated_at: string;
  student_code?: string | null;
}

export interface Workspace {
  id: string;
  owner_id: string;
  name: string;
  created_at: string;
}

export interface Folder {
  id: string;
  workspace_id: string;
  parent_folder_id: string | null;
  name: string;
  created_at: string;
  updated_at: string;
}

export interface FileRecord {
  id: string;
  workspace_id: string;
  folder_id: string | null;
  owner_id: string;
  name: string;
  storage_path: string;
  mime_type: string;
  size_bytes: number;
  created_at: string;
  updated_at: string;
}

export interface ActivityLog {
  id: string;
  workspace_id: string;
  user_id: string;
  action: string;
  target_type: string;
  target_id: string | null;
  metadata: Record<string, unknown>;
  created_at: string;
}

export interface WorkspaceContents {
  folders: Folder[];
  files: FileRecord[];
}

export interface BreadcrumbItem {
  id: string;
  name: string;
  href: string;
}

export interface StorageUsage {
  total_bytes: number;
  file_count: number;
}

export interface UserWithWorkspace extends Profile {
  workspace?: Workspace;
  storage_usage?: StorageUsage;
}

export interface StudentRecord {
  id: string;
  student_code: string;
  canonical_name: string;
  created_at: string;
}

export interface GradeSubject {
  id: string;
  slug: string;
  name: string;
}

export interface SubjectGradeRecord {
  id: string;
  subject_id: string;
  student_code: string;
  grade_part_1: string | null;
  grade_part_2: string | null;
  grade_part_3: string | null;
  grade_part_4: string | null;
  created_at: string;
  updated_at: string;
}

export interface UserGradeLink {
  id: string;
  user_id: string;
  student_code: string;
  created_at: string;
}

export interface UserSubjectGrade {
  subject_slug: string;
  subject_name: string;
  grade_part_1: string | null;
  grade_part_2: string | null;
  grade_part_3: string | null;
  grade_part_4: string | null;
  avg_part_1?: number | null;
  avg_part_2?: number | null;
  avg_part_3?: number | null;
  avg_part_4?: number | null;
}

export interface UserGradeData {
  student_code: string;
  canonical_name: string;
  subjects: UserSubjectGrade[];
}

export interface SystemSettings {
  key: string;
  value: any;
  updated_at: string;
}

// ─── Analytics Dashboard Types ───────────────────────────────

export interface AnalyticsOverview {
  totalStudents: number;
  totalGradesRecorded: number;
  totalSubjects: number;
  averageScore: number;
  highestTotal: number;
  lowestTotal: number;
  highestTotalStudentName: string;
  lowestTotalStudentName: string;
}

export interface StudentRanking {
  studentCode: string;
  studentName: string;
  totalScore: number;
  averageScore: number;
  subjectCount: number;
  rank: number;
}

export interface SubjectAnalytics {
  subjectId: string;
  subjectName: string;
  subjectSlug: string;
  studentCount: number;
  averageTotal: number;
  highestTotal: number;
  lowestTotal: number;
  avgPart1: number | null;
  avgPart2: number | null;
  avgPart3: number | null;
  avgPart4: number | null;
}

export interface GradeDistributionBucket {
  label: string;
  count: number;
  color: string;
}

export interface AnalyticsDashboardData {
  overview: AnalyticsOverview;
  rankings: StudentRanking[];
  subjectStats: SubjectAnalytics[];
  gradeDistribution: GradeDistributionBucket[];
}

/* ---------- Study: lessons, materials, quiz bank ---------- */

export type MaterialKind =
  | "slides"
  | "pdf"
  | "section"
  | "exam"
  | "summary"
  | "video"
  | "note"
  | "link";

export interface Lesson {
  id: string;
  subject_id: string;
  number: number;
  code: string | null;
  title: string;
  summary_md: string | null;
  video_url: string | null;
  sort_order: number;
  created_at: string;
  updated_at: string;
}

export interface LessonWithStats extends Lesson {
  file_count: number;
  question_count: number;
}

export interface Material {
  id: string;
  subject_id: string;
  lesson_id: string | null;
  kind: MaterialKind;
  title: string;
  description: string | null;
  storage_path: string | null;
  external_url: string | null;
  body_md: string | null;
  mime_type: string | null;
  size_bytes: number;
  sort_order: number;
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export type VideoKind = "explain" | "lecture" | "practice";

export interface LessonVideo {
  id: string;
  subject_id: string;
  lesson_id: string | null;
  title: string;
  url: string;
  provider: string;
  kind: VideoKind;
  source: string | null;
  sort_order: number;
  description?: string | null;
}

export interface StudySubject extends GradeSubject {
  lesson_count: number;
  file_count: number;
  question_count: number;
}

export interface QuizBankSummary {
  id: string;
  subject_id: string;
  lesson_id: string | null;
  covers_lessons: number[] | null;
  title: string;
  author: string | null;
  source_url: string | null;
  attribution: string | null;
  question_count: number;
}

export type QuizQuestionKind = "mcq" | "true_false" | "fix_code" | "write_code" | "essay";

export type QuizDifficulty = "easy" | "medium" | "hard";

export interface QuizRubricCheck {
  check: string;
  weight: number;
  label: string;
  negate?: boolean;
}

export interface QuizQuestionRecord {
  id: string;
  quiz_id: string;
  kind: QuizQuestionKind;
  question: string;
  options: string[] | null;
  answer: string | null;
  explanation: string | null;
  difficulty?: QuizDifficulty | null;
  code_snippet?: string | null;
  language?: string | null;
  rubric?: QuizRubricCheck[] | null;
  sort_order: number;
}

export interface LessonQuiz extends QuizBankSummary {
  questions: QuizQuestionRecord[];
}
