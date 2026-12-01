import { z } from "zod";

export const materialKindSchema = z.enum([
  "slides",
  "pdf",
  "section",
  "exam",
  "summary",
  "video",
  "note",
  "link",
]);

const lessonIdSchema = z
  .string()
  .uuid()
  .optional()
  .or(z.literal(""))
  .transform((value) => (value ? value : null));

export const createLessonSchema = z.object({
  subject_id: z.string().uuid("Subject is required"),
  number: z.coerce.number().min(1, "Lesson number must be 1 or more").max(99),
  code: z.string().trim().max(12).optional().or(z.literal("")),
  title: z.string().trim().min(2, "Title is too short").max(200, "Title is too long"),
  summary_md: z.string().max(200000).optional().or(z.literal("")),
  video_url: z.string().trim().url("Enter a valid URL").optional().or(z.literal("")),
});

export const createMaterialSchema = z
  .object({
    subject_id: z.string().uuid("Subject is required"),
    lesson_id: lessonIdSchema,
    kind: materialKindSchema,
    title: z.string().trim().min(2, "Title is too short").max(200, "Title is too long"),
    description: z.string().trim().max(1000).optional().or(z.literal("")),
    external_url: z.string().trim().url("Enter a valid URL").optional().or(z.literal("")),
    body_md: z.string().trim().max(100000).optional().or(z.literal("")),
    sort_order: z.coerce.number().int().min(0).max(9999).optional(),
  })
  .refine((value) => Boolean(value.external_url) || Boolean(value.body_md), {
    message: "Add a link or some text",
    path: ["external_url"],
  });

export const uploadMaterialSchema = z.object({
  subject_id: z.string().uuid("Subject is required"),
  lesson_id: lessonIdSchema,
  kind: materialKindSchema,
  title: z.string().trim().min(2, "Title is too short").max(200, "Title is too long"),
  description: z.string().trim().max(1000).optional().or(z.literal("")),
  sort_order: z.coerce.number().int().min(0).max(9999).optional(),
});

export const deleteMaterialSchema = z.object({
  material_id: z.string().uuid("Invalid material"),
});

export const deleteLessonSchema = z.object({
  lesson_id: z.string().uuid("Invalid lesson"),
});
