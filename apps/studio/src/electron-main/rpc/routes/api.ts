import { os } from "@orpc/server";

export const api = {
  invites: {
    validateBetaInvite: os
      .errors({
        CONFLICT: {
          message: "This invite code has already been used",
        },
        NOT_FOUND: {
          message: "Invalid invite code",
        },
      })
      .handler(() => {
        return {
          invitedEmail: "test@mybuilder.dev",
          valid: false,
        };
      }),
  },
  root: {
    ping: os.handler(() => {
      return "pong";
    }),
  },
  users: {
    getMe: os.handler(() => {
      return {
        email: "mock@mybuilder.dev",
        id: "1",
        image: Math.random() > 0.5 ? "https://mybuilder.dev/icon.png" : undefined,
        name: "Mock User",
      };
    }),
    getMyCredits: os.handler(() => {
      return {
        credits: 0,
      };
    }),
  },
};
