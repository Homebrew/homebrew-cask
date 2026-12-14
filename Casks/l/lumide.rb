cask "lumide" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.0.0"
  sha256 arm:   "9ddc817542fe189d8d7340456aa61a5065b574d7c0ff8b922f4a41293b8571ad",
         intel: "4eb5b78d7bcd90959f9f4a2e433b0aa60b912afe1638920b34f821a1c0808d26"

  url "https://github.com/SoFluffyOS/lumide/releases/download/#{version}/Lumide-#{arch}-#{version}.dmg"
  name "Lumide"
  desc "Agent-native code editor"
  homepage "https://lumide.dev/"

  depends_on macos: :monterey

  app "Lumide.app"

  uninstall quit: "io.sofluffy.lumide"

  zap trash: [
    "~/Library/Application Support/io.sofluffy.lumide",
    "~/Library/Caches/io.sofluffy.lumide",
    "~/Library/HTTPStorages/io.sofluffy.lumide",
    "~/Library/Preferences/io.sofluffy.lumide.plist",
    "~/Library/Saved Application State/io.sofluffy.lumide.savedState",
  ]
end
