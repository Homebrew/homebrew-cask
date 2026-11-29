cask "lumide" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.27.0"
  sha256 arm:   "9416332b16982b12fc11402656f0116d01203efe8d222e8feaddb984389ef70f",
         intel: "d1cd8f678f98f19f932a0d17877b649962c11c33a5d45cc9c371631562a05fe4"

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
