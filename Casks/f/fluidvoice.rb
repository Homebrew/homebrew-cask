cask "fluidvoice" do
  version "1.6.14"
  sha256 "33c7a80dd9438dae08d685c6a7d354959a805201afaec67bee8a3811ad7e68c0"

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
