import { type AIGatewayModel } from "@mybuilder/ai-gateway";
import { atomWithStorage } from "jotai/utils";

export const selectedModelURIAtom = atomWithStorage<
  AIGatewayModel.URI | undefined
>("selectedModelURI", undefined);
