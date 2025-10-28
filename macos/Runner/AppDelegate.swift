import Cocoa
import FlutterMacOS

@main
class AppDelegate: FlutterAppDelegate {
  override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
    return true
  }
  
  override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
    return true
  }
  
  override func applicationDidFinishLaunching(_ notification: Notification) {
    // Set window size and title
    if let window = mainFlutterWindow {
      window.setContentSize(NSSize(width: 1000, height: 700))
      window.minSize = NSSize(width: 800, height: 600)
      window.title = "ReDisk - Directory Migration Tool"
      window.center()
    }
  }
}


