import ProjectDescription

let HOST_BUNDLE_ID = "com.example.SafariDnrPriorityHost"
let EXT_BUNDLE_ID = "\(HOST_BUNDLE_ID).DnrProbeWebExtension"

let signingSettings: SettingsDictionary = [
    "CODE_SIGN_STYLE": "Automatic",
    "CODE_SIGN_IDENTITY": "Apple Development",
    "DEVELOPMENT_TEAM": "",
]

func host() -> Target {
    Target.target(
        name: "SafariDnrPriorityHost",
        destinations: [.mac],
        product: .app,
        bundleId: HOST_BUNDLE_ID,
        deploymentTargets: .macOS("13.0"),
        infoPlist: .file(path: "SafariDnrPriorityHost/Info.plist"),
        sources: ["SafariDnrPriorityHost/**"],
        entitlements: .file(path: "SafariDnrPriorityHost/SafariDnrPriorityHost.entitlements"),
        dependencies: [
            .sdk(name: "SafariServices", type: .framework),
            .target(name: "DnrProbeWebExtension"),
        ],
        settings: .settings(base: signingSettings)
    )
}

func probe() -> Target {
    Target.target(
        name: "DnrProbeWebExtension",
        destinations: [.mac],
        product: .appExtension,
        bundleId: EXT_BUNDLE_ID,
        deploymentTargets: .macOS("13.0"),
        infoPlist: .file(path: "DnrProbeWebExtension/Info.plist"),
        sources: ["DnrProbeWebExtension/*.swift"],
        resources: [
            .glob(pattern: "DnrProbeWebExtension/Resources/*"),
        ],
        entitlements: .file(path: "DnrProbeWebExtension/DnrProbeWebExtension.entitlements"),
        dependencies: [
            .sdk(name: "SafariServices", type: .framework),
        ],
        settings: .settings(base: signingSettings)
    )
}

let project = Project(
    name: "SafariDnrPriority",
    targets: [host(), probe()]
)
