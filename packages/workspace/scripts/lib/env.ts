import { createEnv } from "@t3-oss/env-core";
import { z } from "zod";

export const env = createEnv({
  client: {},
  clientPrefix: "PUBLIC_",
  emptyStringAsUndefined: true,
  runtimeEnv: process.env,
  server: {
    MYBUILDER_AI_GATEWAY_API_KEY: z.string().optional(),
    MYBUILDER_ANTHROPIC_API_KEY: z.string().optional(),
    MYBUILDER_GOOGLE_API_KEY: z.string().optional(),
    MYBUILDER_OPENAI_API_KEY: z.string().optional(),
    MYBUILDER_OPENROUTER_API_KEY: z.string().optional(),
  },
});
