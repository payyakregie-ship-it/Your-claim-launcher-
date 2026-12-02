const { onCall, HttpsError } = require("firebase-functions/v2/https");
const { defineSecret } = require("firebase-functions/params");
const { initializeApp } = require("firebase-admin/app");
const { getAuth } = require("firebase-admin/auth");
const { timingSafeEqual } = require("node:crypto");

initializeApp();

const creatorSetupCode = defineSecret("URCLAIM_CREATOR_SETUP_CODE");

exports.activateCreator = onCall(
  { secrets: [creatorSetupCode], enforceAppCheck: false },
  async (request) => {
    if (!request.auth) {
      throw new HttpsError("unauthenticated", "Sign in before activating Creator access.");
    }

    const supplied = typeof request.data?.setupCode === "string"
      ? request.data.setupCode
      : "";
    const expected = creatorSetupCode.value();

    if (!expected || !supplied || supplied.length !== expected.length) {
      throw new HttpsError("permission-denied", "The Creator setup code is invalid.");
    }

    const suppliedBytes = Buffer.from(supplied, "utf8");
    const expectedBytes = Buffer.from(expected, "utf8");
    if (suppliedBytes.length !== expectedBytes.length ||
        !timingSafeEqual(suppliedBytes, expectedBytes)) {
      throw new HttpsError("permission-denied", "The Creator setup code is invalid.");
    }

    const auth = getAuth();
    const account = await auth.getUser(request.auth.uid);
    await auth.setCustomUserClaims(request.auth.uid, {
      ...(account.customClaims || {}),
      urclaimRole: "creator",
    });

    return { ok: true, role: "creator" };
  }
);
