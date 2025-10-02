import type { ConfigArray } from "@mybuilder/eslint-config/base";

import baseConfig from "@mybuilder/eslint-config/base";

export default [
  ...baseConfig,
  {
    ignores: ["coverage", "*.local"],
  },
] satisfies ConfigArray;
