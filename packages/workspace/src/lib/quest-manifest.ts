import fs from "node:fs/promises";
import path from "node:path";

import { QUEST_MANIFEST_FILE_NAME } from "../constants";
import { type AppDir } from "../schemas/paths";
import {
  type MyBuilderManifest,
  MyBuilderManifestSchema,
} from "../schemas/quest-manifest";
import { type ProjectSubdomain } from "../schemas/subdomains";
import { type WorkspaceConfig } from "../types";
import { absolutePathJoin } from "./absolute-path-join";
import { createAppConfig } from "./app-config/create";

export async function getProjectMyBuilderManifest(
  projectSubdomain: ProjectSubdomain,
  workspaceConfig: WorkspaceConfig,
): Promise<MyBuilderManifest | undefined> {
  const appConfig = createAppConfig({
    subdomain: projectSubdomain,
    workspaceConfig,
  });

  return getMyBuilderManifest(appConfig.appDir);
}

export async function getMyBuilderManifest(
  appDir: AppDir,
): Promise<MyBuilderManifest | undefined> {
  const questConfigPath = absolutePathJoin(appDir, QUEST_MANIFEST_FILE_NAME);

  try {
    const configContent = await fs.readFile(questConfigPath, "utf8");
    const parsed = MyBuilderManifestSchema.safeParse(JSON.parse(configContent));
    if (!parsed.success) {
      return undefined;
    }
    return parsed.data;
  } catch {
    return undefined;
  }
}

export async function updateMyBuilderManifest(
  projectSubdomain: ProjectSubdomain,
  workspaceConfig: WorkspaceConfig,
  updates: Partial<MyBuilderManifest>,
): Promise<void> {
  const appConfig = createAppConfig({
    subdomain: projectSubdomain,
    workspaceConfig,
  });

  const questConfigPath = path.join(appConfig.appDir, QUEST_MANIFEST_FILE_NAME);

  let existingConfig: MyBuilderManifest = {
    icon: {
      background: "#525252",
      lucide: "box",
    },
    name: "",
  };

  try {
    const existing = await getMyBuilderManifest(appConfig.appDir);
    if (existing) {
      existingConfig = existing;
    }
  } catch {
    // File doesn't exist or is invalid, use default config
  }

  const updatedConfig: MyBuilderManifest = {
    ...existingConfig,
    ...updates,
    icon: updates.icon
      ? {
          ...existingConfig.icon,
          ...updates.icon,
        }
      : existingConfig.icon,
  };

  await fs.writeFile(questConfigPath, JSON.stringify(updatedConfig, null, 2));
}
