import Link from "next/link";
import { requireAuthWithProfile } from "@/services/auth.service";
import { getUserGradeData } from "@/services/grade.service";
import { getStudentRanks } from "@/services/rank.service";
import { getHideGrades } from "@/services/preferences.service";
import { GradesVisibilityToggle } from "@/components/grades/grades-visibility-toggle";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { GraduationCap, User, Hash, Award, BookOpen, Code, Trophy, Info, EyeOff } from "lucide-react";

/**
 * Isolates a number (or a number with a sign) so bidi layout cannot reorder it
 * against the Arabic around it: "المركز 23 من 148" and "80%" stay in that order.
 */
function Num({ children, className }: { children: React.ReactNode; className?: string }) {
  return (
    <span dir="ltr" style={{ unicodeBidi: "isolate" }} className={className}>
      {children}
    </span>
  );
}

export default async function GradesPage() {
  const { user } = await requireAuthWithProfile();
  const gradeData = await getUserGradeData(user.id);
  const hideGrades = gradeData ? await getHideGrades(user.id) : false;
  const ranks = gradeData?.student_code ? await getStudentRanks(gradeData.student_code) : null;
  const rankBySlug = new Map((ranks?.subjects || []).map((r) => [r.subject_slug, r]));



  return (
    <div className="space-y-6 max-w-4xl mx-auto">
      {/* Header */}
      <div className="flex items-start justify-between gap-4">
        <div>
        <h1 className="text-2xl font-bold text-white flex items-center gap-3">
          <div className="h-10 w-10 rounded-xl bg-gradient-to-br from-amber-500/20 to-orange-500/20 border border-amber-500/20 flex items-center justify-center">
            <GraduationCap className="h-5 w-5 text-amber-400" />
          </div>
          Your Grades
        </h1>
        <p className="text-zinc-400 text-sm mt-2 ml-[52px]">
          View your linked grade records
        </p>
        </div>
        {gradeData && !hideGrades && <GradesVisibilityToggle variant="hide" />}
      </div>

      {gradeData ? (
        <div className="space-y-6">
          {/* Identity Card */}
          <Card className="border-zinc-800 bg-zinc-900/50 overflow-hidden">
            <div className="h-1 bg-gradient-to-r from-violet-500 to-fuchsia-500" />
            <CardContent className="p-6">
              <div className="flex flex-col md:flex-row gap-6">
                <div className="flex items-center gap-4 flex-1">
                  <div className="h-12 w-12 rounded-lg bg-zinc-800 border border-zinc-700 flex items-center justify-center shrink-0">
                    <User className="h-6 w-6 text-zinc-400" />
                  </div>
                  <div className="min-w-0">
                    <p className="text-xs font-medium text-zinc-500 uppercase tracking-wider mb-1">Student Name</p>
                    <p className="text-xl font-semibold text-white break-words" dir="auto">
                      {gradeData.canonical_name}
                    </p>
                  </div>
                </div>
                <div className="flex items-center gap-4 flex-1">
                  <div className="h-12 w-12 rounded-lg bg-zinc-800 border border-zinc-700 flex items-center justify-center shrink-0">
                    <Hash className="h-6 w-6 text-zinc-400" />
                  </div>
                  <div>
                    <p className="text-xs font-medium text-zinc-500 uppercase tracking-wider mb-1">Student Code</p>
                    <p className="text-xl font-mono font-semibold text-white">
                      {gradeData.student_code}
                    </p>
                  </div>
                </div>
              </div>
            </CardContent>
          </Card>

          {hideGrades ? (
            <Card className="border-zinc-800 bg-zinc-900/50 overflow-hidden">
              <div className="h-1 bg-gradient-to-r from-zinc-600 to-zinc-500" />
              <CardContent className="p-8 flex flex-col items-center text-center gap-4">
                <div className="h-14 w-14 rounded-2xl bg-zinc-800/60 border border-zinc-700 flex items-center justify-center">
                  <EyeOff className="h-7 w-7 text-zinc-400" />
                </div>
                <div>
                  <p className="text-white font-semibold text-lg">درجاتك مخفية</p>
                  <p className="text-zinc-400 text-sm mt-2 max-w-md leading-6" dir="rtl">
                    إنت طلبت إن درجاتك ما تظهرش على الشاشة، فدرجاتك وترتيبك مستخبيين هنا.
                    ده إخفاء للعرض بس، درجاتك محفوظة زي ما هي، والدكتور شايفها عادي، ومكانك في الترتيب ما اتغيرش.
                  </p>
                </div>
                <GradesVisibilityToggle variant="show" />
              </CardContent>
            </Card>
          ) : (
            <>
            {/* Overall rank */}
            {ranks?.overall && (
              <Card className="border-zinc-800 bg-zinc-900/50 overflow-hidden">
                <div className="h-1 bg-gradient-to-r from-amber-400 to-yellow-500" />
                <CardContent className="p-5 flex flex-col sm:flex-row sm:items-center gap-4">
                  <div className="h-12 w-12 rounded-lg bg-amber-500/10 border border-amber-500/20 flex items-center justify-center shrink-0">
                    <Trophy className="h-6 w-6 text-amber-400" />
                  </div>
                  <div className="flex-1">
                    <p className="text-xs font-medium text-zinc-500 uppercase tracking-wider mb-1">Overall rank</p>
                    <p dir="rtl" className="text-white text-lg font-semibold">
                      المركز{" "}
                      <Num className="text-amber-400">{ranks.overall.position}</Num> من{" "}
                      <Num>{ranks.overall.ranked_students}</Num> طالب
                    </p>
                    <p dir="rtl" className="text-xs text-zinc-500 mt-1">
                      متوسط النسبة:{" "}
                      <Num>{`${ranks.overall.average_percentage}%`}</Num>
                      {" · "}عدد المواد المحسوبة: <Num>{ranks.overall.subjects_counted}</Num>
                    </p>
                  </div>
                </CardContent>
              </Card>
            )}

            {/* How the ranking is worked out */}
            <div className="rounded-lg border border-zinc-800 bg-zinc-900/40 p-4 flex items-start gap-3">
              <Info className="h-4 w-4 text-zinc-500 shrink-0 mt-0.5" />
              <div className="text-xs leading-6 text-zinc-400" dir="rtl">
                <p>
                  الترتيب محسوب من الدرجات المرفوعة على الموقع فقط، ومش من كل درجاتك في المادة، فمكانك ممكن يتغير لما تنزل باقي الدرجات.
                </p>
                <p>
                  ترتيب المادة = مجموع درجاتك المرفوعة في المادة مقارنة بكل طالب عنده درجة مرفوعة في نفس المادة. الطلاب اللي لسه من غير درجات مش داخلين في الترتيب خالص.
                </p>
                <p>
                  الترتيب العام = متوسط النسبة المئوية في المواد اللي عندك فيها درجات (مش مجموع الدرجات الخام)، عشان اللي عنده مادتين ما يسبقش اللي عنده خمس مواد.
                </p>
                <p>الطلاب اللي ليهم نفس الدرجة بياخدوا نفس المركز، واللي بعدهم بياخد مركزه الحقيقي.</p>
              </div>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
              {gradeData.subjects.map((subject, index) => (
                <Card key={index} className="border-zinc-800 bg-zinc-900/50 overflow-hidden flex flex-col h-full">
                  <div className={`h-1.5 ${index % 2 === 0 ? "bg-gradient-to-r from-amber-500 to-orange-500" : "bg-gradient-to-r from-emerald-400 to-emerald-600"}`} />
                  <CardHeader className="pb-4 pt-6">
                    <CardTitle className="text-lg text-zinc-200 flex items-center gap-2">
                      <BookOpen className={`h-5 w-5 ${index % 2 === 0 ? "text-amber-400" : "text-emerald-400"}`} />
                      {subject.subject_name}
                    </CardTitle>
                  </CardHeader>
                  <CardContent className="flex-1 flex flex-col justify-center">
                    {rankBySlug.get(subject.subject_slug) && (
                      <div className="mb-3 flex items-center justify-between p-3 rounded-xl bg-amber-500/5 border border-amber-500/20">
                        <span className="text-sm font-medium text-zinc-300 flex items-center gap-2">
                          <Trophy className="h-4 w-4 text-amber-400" />
                          المركز في المادة
                        </span>
                        <span dir="rtl" className="text-sm text-zinc-300">
                          <Num className="text-amber-400 font-bold text-lg">{rankBySlug.get(subject.subject_slug)!.position}</Num>
                          {" "}من <Num>{rankBySlug.get(subject.subject_slug)!.ranked_students}</Num>
                        </span>
                      </div>
                    )}
                    <div className="space-y-3">
                      <div className="flex items-center justify-between p-3 rounded-xl bg-zinc-800/40 border border-zinc-800">
                        <span className="text-sm font-medium text-zinc-400">Oral</span>
                        <div className="text-right">
                          <div className={`text-xl font-bold ${index % 2 === 0 ? "text-amber-400" : "text-emerald-400"}`}>
                            {subject.grade_part_1 || "N/A"}
                          </div>
                          {subject.avg_part_1 != null && subject.grade_part_1 !== "(لم تظهر بعد)" && (
                            <div className="text-xs text-zinc-500 mt-0.5">(Avg: {subject.avg_part_1})</div>
                          )}
                        </div>
                      </div>
                      <div className="flex items-center justify-between p-3 rounded-xl bg-zinc-800/40 border border-zinc-800">
                        <span className="text-sm font-medium text-zinc-400">Midterm</span>
                        <div className="text-right">
                          <div className={`text-xl font-bold ${index % 2 === 0 ? "text-amber-400" : "text-emerald-400"}`}>
                            {subject.grade_part_2 || "N/A"}
                          </div>
                          {subject.avg_part_2 != null && subject.grade_part_2 !== "(لم تظهر بعد)" && (
                            <div className="text-xs text-zinc-500 mt-0.5">(Avg: {subject.avg_part_2})</div>
                          )}
                        </div>
                      </div>
                      <div className="flex items-center justify-between p-3 rounded-xl bg-zinc-800/40 border border-zinc-800">
                        <span className="text-sm font-medium text-zinc-400">Practical</span>
                        <div className="text-right">
                          <div className={`text-xl font-bold ${index % 2 === 0 ? "text-amber-400" : "text-emerald-400"}`}>
                            {subject.grade_part_3 || "N/A"}
                          </div>
                          {subject.avg_part_3 != null && subject.grade_part_3 !== "(لم تظهر بعد)" && (
                            <div className="text-xs text-zinc-500 mt-0.5">(Avg: {subject.avg_part_3})</div>
                          )}
                        </div>
                      </div>
                      <div className="flex items-center justify-between p-3 rounded-xl bg-zinc-800/40 border border-zinc-800">
                        <span className="text-sm font-medium text-zinc-400">Coursework</span>
                        <div className="text-right">
                          <div className={`text-xl font-bold ${index % 2 === 0 ? "text-amber-400" : "text-emerald-400"}`}>
                            {subject.grade_part_4 || "N/A"}
                          </div>
                          {subject.avg_part_4 != null && subject.grade_part_4 !== "(لم تظهر بعد)" && (
                            <div className="text-xs text-zinc-500 mt-0.5">(Avg: {subject.avg_part_4})</div>
                          )}
                        </div>
                      </div>
                    </div>
                  </CardContent>
                </Card>
              ))}
            
              {gradeData.subjects.length === 0 && (
                <div className="col-span-full text-center py-8">
                  <Award className="h-8 w-8 text-zinc-600 mx-auto mb-3" />
                  <p className="text-zinc-400 text-sm">No grades recorded for any subject yet.</p>
                </div>
              )}
            </div>
            </>
          )}
        </div>
      ) : (
        /* Empty state — no code linked */
        <Card className="border-zinc-800 bg-zinc-900/50">
          <CardContent className="py-16 flex flex-col items-center justify-center text-center">
            <div className="h-16 w-16 rounded-2xl bg-zinc-800/60 border border-zinc-700 flex items-center justify-center mb-4">
              <GraduationCap className="h-8 w-8 text-zinc-500" />
            </div>
            <h3 className="text-lg font-semibold text-zinc-300 mb-2" dir="rtl">
              لسه مفيش كود طالب مربوط بحسابك
            </h3>
            <p className="text-sm text-zinc-500 max-w-sm leading-6" dir="rtl">
              لو عندك كود الطالب، اربطه من الإعدادات دلوقتي وهتشوف درجاتك وترتيبك هنا.
              لو الكود مش بيشتغل، كلّم الدكتور.
            </p>
            <Link
              href="/settings"
              className="mt-5 inline-flex items-center rounded-lg bg-violet-600 px-4 py-2 text-sm font-medium text-white hover:bg-violet-500"
              dir="rtl"
            >
              اربط كود الطالب
            </Link>
          </CardContent>
        </Card>
      )}
    </div>
  );
}
