cask "mrbizarro-phosphene" do
  version "5.1.0"
  sha256 "3df7c75d096b10523d6ac1499fc8231d6193080413a8a9b3a4f7b9bbeef7510e"

  url "https://phosphene.video/app/Phosphene-#{version}.dmg"
  name "Phosphene"
  desc "Offline AI video, image, speech, and music studio for Apple Silicon"
  homepage "https://phosphene.video/"

  livecheck do
    url "https://phosphene.video/download/"
    regex(/href=.*?Phosphene[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  conflicts_with cask: "phosphene"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Phosphene.app"

  uninstall quit: "app.phosphene.mac"

  zap trash: [
    "~/.phosphene",
    "~/Library/Application Support/Phosphene",
    "~/Library/Caches/app.phosphene.mac",
    "~/Library/Preferences/app.phosphene.mac.plist",
    "~/Library/Saved Application State/app.phosphene.mac.savedState",
  ]
end
