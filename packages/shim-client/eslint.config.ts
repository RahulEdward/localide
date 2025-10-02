import type { ConfigArray } from "@mybuilder/eslint-config/base";

import baseConfig from "@mybuilder/eslint-config/react-with-tailwind";

export default [...baseConfig, { ignores: ["dist"] }] satisfies ConfigArray;
