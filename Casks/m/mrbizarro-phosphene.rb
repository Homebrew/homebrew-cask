cask "mrbizarro-phosphene" do
  version "5.2.21"
  sha256 "ba14131f6af6302105c4cb46c3133433518d210a7fbc44ddb4e3522e12132a15"

  url "https://phosphene.video/app/Phosphene-#{version}.dmg"
  name "Phosphene"
  desc "AI video, image, speech and music generator"
  homepage "https://phosphene.video/"

  livecheck do
    url "https://phosphene.video/download/"
    regex(/href=.*?Phosphene[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  auto_updates true
  conflicts_with cask: "phosphene"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Phosphene.app"

  uninstall quit: "app.phosphene.mac"

  zap trash: [
        "~/.phosphene",
        "~/Library/Caches/app.phosphene.mac",
        "~/Library/HTTPStorages/app.phosphene.mac",
        "~/Library/Preferences/app.phosphene.mac.plist",
        "~/Library/Saved Application State/app.phosphene.mac.savedState",
        "~/Library/WebKit/app.phosphene.mac",
      ],
      rmdir: "~/Library/Application Support/Phosphene"
end
