export const APP_PRIVATE_FOLDER = ".mybuilder";
export const QUEST_MANIFEST_FILE_NAME = "mybuilder.json";
export const WORKSPACE_FOLDER = "workspace";
export const PREVIEWS_FOLDER = "previews";
export const PROJECTS_FOLDER = "projects";
export const SANDBOXES_FOLDER = "sandboxes";
export const REGISTRY_TEMPLATES_FOLDER = "templates";
export const SESSIONS_DB_FILE_NAME = "sessions.db";
export const SESSIONS_TABLE_NAME = "sessions";
export const REGISTRY_APPS_FOLDER = "apps";
export const DEFAULT_TEMPLATE_NAME = "basic";

export const APP_STATUSES = [
  "error",
  "loading",
  "not-found",
  "ready",
  "stopped",
  "not-runnable",
  "unknown",
] as const;

export const GIT_AUTHOR = { email: "agent@mybuilder.dev", name: "MyBuilder Agent" };
export const WEBSITE_URL = "https://mybuilder.dev";
export const APP_NAME = "MyBuilder";
