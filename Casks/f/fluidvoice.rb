cask "fluidvoice" do
  version "1.6.15"
  sha256 "4abc0e150f6b6f80279bac6c1a64fa523ebc0e3bcbb1c692621a4b6b5853da19"

  url "https://github.com/altic-dev/FluidVoice/releases/download/v#{version}/Fluid-oss-#{version}.dmg"
  name "FluidVoice"
  desc "Offline voice-to-text dictation app with AI enhancement"
  homepage "https://altic.dev/fluid"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "FluidVoice.app"

  uninstall quit: "com.FluidApp.app"

  zap trash: [
    "~/Library/Application Support/com.FluidApp.app",
    "~/Library/Application Support/FluidAudio",
    "~/Library/Application Support/FluidVoice",
    "~/Library/Caches/com.FluidApp.app",
    "~/Library/Caches/FluidAudio",
    "~/Library/HTTPStorages/com.FluidApp.app",
    "~/Library/Logs/Fluid",
    "~/Library/Preferences/com.FluidApp.app.plist",
  ]
end
