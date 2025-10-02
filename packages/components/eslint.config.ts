import type { ConfigArray } from "@mybuilder/eslint-config/base";

import baseConfig from "@mybuilder/eslint-config/react";

export default [
  ...baseConfig,
  {
    ignores: ["coverage"],
  },
] satisfies ConfigArray;
