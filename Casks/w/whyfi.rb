cask "whyfi" do
  version "1.4.5,25"
  sha256 "557b71446a0fc913e645009a9f0f15eccafe491f492c9f97bc0eb1f6cf88a42a"

  url "https://cdn.amore.computer/releases/com.whyfi.app/#{version.csv.first}-#{version.csv.second}/WhyFi.dmg"
  name "WhyFi"
  desc "Menu bar Wi-Fi monitor and diagnostics app"
  homepage "https://whyfi.network/"

  livecheck do
    url "https://updates.whyfi.network/v1/apps/com.whyfi.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :ventura

  app "WhyFi.app"

  zap trash: [
    "~/Library/Application Support/WhyFi",
    "~/Library/Caches/com.whyfi.app",
    "~/Library/HTTPStorages/com.whyfi.app",
    "~/Library/Logs/WhyFi",
    "~/Library/Preferences/com.whyfi.app.plist",
    "~/Library/WebKit/com.whyfi.app",
  ]
end
