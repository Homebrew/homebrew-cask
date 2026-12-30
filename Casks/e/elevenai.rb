cask "elevenai" do
  version "1.1.7"
  sha256 "0869e943137a7924df0eccc7b432460931d5aca84179a5fcf32acecca407305f"

  url "https://eleven-apps-public-cdn-elevenscribe.elevenlabs.io/ElevenAI-#{version}-arm64-mac.zip"
  name "ElevenAI"
  desc "Meeting transcription and dictation tool"
  homepage "https://elevenlabs.io/elevenai"

  livecheck do
    url "https://eleven-apps-public-cdn-elevenscribe.elevenlabs.io/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "ElevenAI.app"

  zap trash: [
    "~/Library/Application Support/ElevenScribe",
    "~/Library/Caches/elevenscribe-updater",
    "~/Library/Caches/io.elevenlabs.elevenscribe",
    "~/Library/Caches/io.elevenlabs.elevenscribe.ShipIt",
    "~/Library/HTTPStorages/io.elevenlabs.elevenscribe",
    "~/Library/Preferences/io.elevenlabs.elevenscribe.plist",
  ]
end
