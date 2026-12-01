/** Maximum file upload size in bytes (50 MB) */
export const MAX_FILE_SIZE = 50 * 1024 * 1024;

/** Maximum file name length */
export const MAX_FILENAME_LENGTH = 255;

/** Maximum folder name length */
export const MAX_FOLDER_NAME_LENGTH = 100;

/** Supabase Storage bucket name (private per-user files) */
export const STORAGE_BUCKET = "files";

/** Supabase Storage bucket for shared study materials (read by every signed-in user) */
export const MATERIALS_BUCKET = "materials";

/** Maximum size for a single study-material upload (50 MB) */
export const MAX_MATERIAL_FILE_SIZE = 50 * 1024 * 1024;

/** Study material kinds, in display order, with Arabic labels */
export const MATERIAL_KINDS = [
  { value: "slides", label: "سلايدات", icon: "Presentation" },
  { value: "pdf", label: "PDF", icon: "FileText" },
  { value: "section", label: "سكشن / لاب", icon: "Terminal" },
  { value: "exam", label: "امتحانات", icon: "FileCheck" },
  { value: "summary", label: "ملخصات", icon: "Notebook" },
  { value: "video", label: "فيديوهات", icon: "PlayCircle" },
  { value: "note", label: "ملاحظات", icon: "StickyNote" },
  { value: "link", label: "لينكات", icon: "Link2" },
] as const;

/** Allowed file MIME types (empty = allow all) */
export const ALLOWED_FILE_TYPES: string[] = [];

/** Blocked file extensions for security */
export const BLOCKED_EXTENSIONS = [
  ".exe", ".bat", ".cmd", ".com", ".msi", ".scr",
  ".ps1", ".vbs", ".js", ".wsf", ".wsh",
];

/** Default items per page */
export const DEFAULT_PAGE_SIZE = 50;

/** Activity log action types */
export const ACTIONS = {
  FILE_UPLOAD: "file.upload",
  FILE_DOWNLOAD: "file.download",
  FILE_DELETE: "file.delete",
  FILE_RENAME: "file.rename",
  FILE_MOVE: "file.move",
  FOLDER_CREATE: "folder.create",
  FOLDER_DELETE: "folder.delete",
  FOLDER_RENAME: "folder.rename",
  FOLDER_MOVE: "folder.move",
} as const;

/** Target types for activity logs */
export const TARGET_TYPES = {
  FILE: "file",
  FOLDER: "folder",
  WORKSPACE: "workspace",
} as const;

/** Routes */
export const ROUTES = {
  HOME: "/",
  LOGIN: "/login",
  SIGNUP: "/signup",
  RESET_PASSWORD: "/reset-password",
  DASHBOARD: "/dashboard",
  WORKSPACE: (id: string) => `/workspace/${id}`,
  FOLDER: (workspaceId: string, folderId: string) =>
    `/workspace/${workspaceId}/folder/${folderId}`,
  ADMIN: "/admin",
  ANALYTICS: "/admin/analytics",
  SETTINGS: "/settings",
  GRADES: "/grades",
  MATERIALS: "/materials",
  MATERIAL: (slug: string) => `/materials/${slug}`,
  LESSON: (slug: string, n: number) => `/materials/${slug}/l/${n}`,
  FULL_EXAM: (slug: string) => `/materials/${slug}/exam`,
  ADMIN_MATERIALS: "/admin/materials",
  QUIZ_BANK: "/quiz/bank",
} as const;
