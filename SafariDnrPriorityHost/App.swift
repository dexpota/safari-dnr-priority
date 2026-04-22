import SwiftUI

@main
struct SafariDnrPriorityHostApp: App {
    var body: some Scene {
        WindowGroup("Safari DNR Priority Host") {
            Text("Enable the DNR Probe extension in Safari → Settings → Extensions.")
                .padding()
                .frame(minWidth: 400, minHeight: 200)
        }
    }
}
