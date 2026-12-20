cask "vocamac" do
  version "1.3.2"
  sha256 "a2709c71c4612db7e3785a1ce6de1f29a9901782e075e86a70ad714b04100369"

  url "https://github.com/VocaHQ/vocamac/releases/download/v#{version}/VocaMac-#{version}-arm64.dmg"
  name "VocaMac"
  desc "On-device voice-to-text dictation"
  homepage "https://vocamac.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "VocaMac.app"

  uninstall quit: "com.vocamac.app"

  zap trash: [
    "~/Library/Application Support/VocaMac",
    "~/Library/Caches/com.vocamac.app",
    "~/Library/HTTPStorages/com.vocamac.app",
    "~/Library/Preferences/com.vocamac.app.plist",
  ]
end
