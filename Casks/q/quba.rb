cask "quba" do
  on_arm do
    version "2.1.0"
    sha256 "d6a8e95eac923e69c77e5e137d20b34370a13a853f039193d11c8762b43f0dba"

    url "https://github.com/ZUGFeRD/quba-viewer/releases/download/v#{version}/Quba-#{version}-macos-arm64.dmg"

    livecheck do
      url :url
      strategy :github_latest
    end
  end
  on_intel do
    version "1.5.1"
    sha256 "7558b83c03847c872a80fe658eabcde17db2e1f02eab5a79c43141508fd85ba2"

    url "https://github.com/ZUGFeRD/quba-viewer/releases/download/v#{version}/Quba-#{version}-universal.dmg"

    livecheck do
      skip "Legacy version"
    end
  end

  name "Quba-Viewer"
  desc "Viewer for electronic invoices"
  homepage "https://quba-viewer.org/"

  depends_on :macos

  app "Quba.app"

  zap trash: [
    "~/Library/Application Support/Quba",
    "~/Library/Preferences/org.quba-viewer.quba.#{version.major}.plist",
    "~/Library/Preferences/org.quba-viewer.viewer.plist",
    "~/Library/Preferences/org.quba.viewer.manager.plist",
    "~/Library/Saved Application State/org.quba-viewer.viewer.savedState",
  ]
end
