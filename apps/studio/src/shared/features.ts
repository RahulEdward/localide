const features: Record<"mybuilderAccounts", boolean> = {
  mybuilderAccounts: false,
};

type FeatureKey = keyof typeof features;

export const isFeatureEnabled = (key: FeatureKey) => features[key];
