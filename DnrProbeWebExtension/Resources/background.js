// DNR Probe — reproduces a suspected Safari bug:
// Rule 1 (priority 2, allowAllRequests) is meant to whitelist example.com
// even though Rule 2 (priority 1, redirect) lists example.com among the redirected domains.
// Expected: example.com loads. example.org and iana.org redirect to https://google.com.

const RULES = [
  {
    id: 1,
    priority: 2,
    condition: {
      requestDomains: ["example.com"],
      resourceTypes: ["main_frame"]
    },
    action: { type: "allowAllRequests" }
  },
  {
    id: 2,
    priority: 1,
    condition: {
      requestDomains: ["example.com", "example.org", "iana.org"],
      resourceTypes: ["main_frame"]
    },
    action: {
        type: "redirect",
        redirect: {
            url: "https://google.com"
        }
    }
  }
];

const RULE_IDS = RULES.map(r => r.id);

async function installRules() {
  try {
    await browser.declarativeNetRequest.updateDynamicRules({
      removeRuleIds: RULE_IDS,
      addRules: RULES
    });
    const installed = await browser.declarativeNetRequest.getDynamicRules();
    console.log("[dnr-probe] rules installed:", JSON.stringify(installed, null, 2));
  } catch (err) {
    console.error("[dnr-probe] failed to install rules:", err);
  }
}

function subscribeMatchFeedback() {
  const dnr = browser.declarativeNetRequest;
  if (dnr && dnr.onRuleMatchedDebug && typeof dnr.onRuleMatchedDebug.addListener === "function") {
    dnr.onRuleMatchedDebug.addListener((info) => {
      console.log("[dnr-probe] rule matched:", JSON.stringify(info));
    });
    console.log("[dnr-probe] subscribed to onRuleMatchedDebug");
  } else {
    console.warn(
      "[dnr-probe] onRuleMatchedDebug not available; " +
      "call `await browser.declarativeNetRequest.getMatchedRules()` from this console to inspect matches."
    );
  }
}

subscribeMatchFeedback();

browser.runtime.onInstalled.addListener(installRules);
browser.runtime.onStartup.addListener(installRules);
