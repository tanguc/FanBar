import Foundation
import XCTest

final class SoftwareUpdateConfigurationTests: XCTestCase {
    /// local fork: no update feed, no report service, no automatic checks
    func testForkShipsWithoutNetworkEndpoints() throws {
        let repositoryRoot = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
        let infoPlistURL = repositoryRoot.appendingPathComponent("App/Info.plist")
        let data = try Data(contentsOf: infoPlistURL)
        let plist = try XCTUnwrap(
            PropertyListSerialization.propertyList(from: data, format: nil)
                as? [String: Any]
        )

        XCTAssertNil(plist["SUFeedURL"])
        XCTAssertNil(plist["FanBarCompatibilityServiceURL"])
        XCTAssertNotEqual(plist["SUEnableSystemProfiling"] as? Bool, true)
        XCTAssertEqual(plist["SUEnableAutomaticChecks"] as? Bool, false)
        XCTAssertEqual(plist["SUAutomaticallyUpdate"] as? Bool, false)
    }

    func testSparkleLicenseIsIncludedInPackagedResources() throws {
        let repositoryRoot = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
        let licenseURL = repositoryRoot.appendingPathComponent(
            "ThirdParty/Sparkle-LICENSE.txt"
        )
        let license = try String(contentsOf: licenseURL, encoding: .utf8)
        let packagingScript = try String(
            contentsOf: repositoryRoot.appendingPathComponent("scripts/package-app.sh"),
            encoding: .utf8
        )

        XCTAssertTrue(license.contains("Copyright (c) 2006-2013 Andy Matuschak"))
        XCTAssertTrue(license.contains("EXTERNAL LICENSES"))
        XCTAssertTrue(packagingScript.contains("Sparkle-LICENSE.txt"))
    }
}
