import UIKit
import Capacitor

/// Bridge view controller for Pitch Counter. Registers the app-local
/// PitchCounterBridgePlugin plugin before the page loads.
class ViewController: CAPBridgeViewController {
    override func capacitorDidLoad() {
        bridge?.registerPluginInstance(PitchCounterBridgePlugin())
    }
}
