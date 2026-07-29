import Foundation
import SwiftUI
import Security

/// Open-source version of MacUnzip - Always FREE tier, promotes Pro upgrade.
@MainActor
final class LicenseManager: ObservableObject {
    
    static let shared = LicenseManager()
    
    @Published private(set) var isProLicensed = false
    @Published private(set) var licenseKey: String?
    @Published private(set) var activationStatus: ActivationStatus = .free
    
    enum ActivationStatus {
        case free
        case pro
        case trialExpired
        case invalid
        
        var description: String {
            switch self {
            case .free: return "免费版"
            case .pro: return "专业版"
            case .trialExpired: return "试用已过期"
            case .invalid: return "无效的许可证"
            }
        }
    }
    
    init() {
        // ALWAYS FREE - Open Source Version
        self.activationStatus = .free
        print("🔓 MacUnzip-Lite: Free tier activated")
    }
    
    func activateWithCode(email: String, code: String) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            guard let self else { return }
            
            if code == "FREE-TRY-PRO" {
                self.presentUpgradeMessage()
            } else {
                self.activationStatus = .invalid
            }
        }
    }
    
    private func presentUpgradeMessage() {
        print("💡 User interested in upgrading to Pro")
        print("Website: https://gerymk.qd.je/")
    }
    
    func requireFeature(for featureName: String) -> Bool {
        // All features are free in Lite version
        return false
    }
}
