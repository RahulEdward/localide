import { AppIconsSchema } from "@mybuilder/shared/icons";
import { z } from "zod";

export const MyBuilderManifestSchema = z.object({
  description: z.string().optional(),
  icon: z
    .object({
      background: z.string(),
      // eslint-disable-next-line unicorn/prefer-top-level-await
      lucide: AppIconsSchema.catch("square-dashed"),
    })
    .optional(),
  name: z.string(),
});

export type MyBuilderManifest = z.output<typeof MyBuilderManifestSchema>;
