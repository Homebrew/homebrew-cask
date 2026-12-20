cask "proton-pass" do
  version "1.46.0"
  sha256 "dd2b7bcc62eb508a8e8c3087dbfe5467c00f85f9126392a22ec1d9bd57734a45"

  url "https://proton.me/download/pass/macos/ProtonPass_#{version}.dmg"
  name "Proton Pass"
  desc "Desktop client for Proton Pass"
  homepage "https://proton.me/pass"

  livecheck do
    url "https://proton.me/download/pass/macos/version.json"
    strategy :json do |json|
      json["Releases"]&.map do |item|
        next unless item["CategoryName"]&.match?("Stable")

        item["Version"]
      end
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Proton Pass.app"

  uninstall launchctl: "me.proton.pass.electron.xpcservice"

  zap trash: [
    "~/Library/Application Scripts/me.proton.pass.electron.xpcservice",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/me.proton.pass.electron.sfl*",
    "~/Library/Application Support/Proton Pass",
    "~/Library/Caches/me.proton.pass.electron",
    "~/Library/Caches/me.proton.pass.electron.ShipIt",
    "~/Library/Containers/me.proton.pass.electron.xpcservice",
    "~/Library/HTTPStorages/me.proton.pass.electron",
    "~/Library/Logs/Proton Pass",
    "~/Library/Preferences/me.proton.pass.electron.plist",
    "~/Library/Saved Application State/me.proton.pass.electron.savedState",
  ]
end
