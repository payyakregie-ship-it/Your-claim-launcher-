const { onCall, HttpsError } = require("firebase-functions/v2/https");
const { defineSecret } = require("firebase-functions/params");
const { initializeApp } = require("firebase-admin/app");
const { getAuth } = require("firebase-admin/auth");
const { timingSafeEqual } = require("node:crypto");

initializeApp();

const creatorSetupCode = defineSecret("URCLAIM_CREATOR_SETUP_CODE");
const geodeBuildToken = defineSecret("URCLAIM_GEODE_BUILD_TOKEN");

exports.requestGeodeBuild = onCall(
  { secrets: [geodeBuildToken], enforceAppCheck: false, timeoutSeconds: 30 },
  async (request) => {
    if (!request.auth) {
      throw new HttpsError("unauthenticated", "Sign in before building a mod.");
    }

    const source = typeof request.data?.cppSource === "string" ? request.data.cppSource : "";
    if (!source.trim() || source.length > 40000) {
      throw new HttpsError("invalid-argument", "C++ source must be between 1 and 40,000 characters.");
    }
    if (/\u0000/.test(source)) {
      throw new HttpsError("invalid-argument", "The source contains invalid characters.");
    }

    const token = geodeBuildToken.value();
    if (!token) {
      throw new HttpsError("failed-precondition", "The URCLAIM Geode build token has not been configured.");
    }

    const now = Date.now();
    const modId = "urclaim222.generated_" + now.toString(36);
    const payload = {
      ref: "main",
      inputs: {
        source_b64: Buffer.from(source, "utf8").toString("base64"),
        mod_id: modId,
        mod_name: "URCLAIM Generated Mod",
        mod_description: "AI-generated Geometry Dash mod built by URCLAIM."
      }
    };

    const response = await fetch(
      "https://api.github.com/repos/payyakregie-ship-it/Urc-louncher-for-geode/actions/workflows/build-generated-mod.yml/dispatches",
      {
        method: "POST",
        headers: {
          "Accept": "application/vnd.github+json",
          "Authorization": "Bearer " + token,
          "X-GitHub-Api-Version": "2022-11-28",
          "Content-Type": "application/json"
        },
        body: JSON.stringify(payload)
      }
    );

    if (!response.ok) {
      const detail = (await response.text()).slice(0, 500);
      console.error("Geode build dispatch failed", response.status, detail);
      throw new HttpsError("internal", "GitHub could not start the Geode build. Check the URCLAIM build token permissions.");
    }

    return {
      ok: true,
      modId,
      workflowUrl: "https://github.com/payyakregie-ship-it/Urc-louncher-for-geode/actions/workflows/build-generated-mod.yml",
      message: "Build queued. Open the workflow page and download the URCLAIM-EXECUTABLE-GEODE-MOD artifact after the run succeeds."
    };
  }
);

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
