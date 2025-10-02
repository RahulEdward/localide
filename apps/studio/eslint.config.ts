import type { ConfigArray } from "@mybuilder/eslint-config/base";

import baseConfig from "@mybuilder/eslint-config/react-with-tailwind";

export default [
  ...baseConfig,
  {
    ignores: [
      "**/*.snap",
      "*.local",
      "src/client/routeTree.gen.ts",
      ".vite",
      "coverage",
      "out",
      "fixtures",
      "templates",
      "dist",
      "bin",
    ],
  },
] satisfies ConfigArray;
