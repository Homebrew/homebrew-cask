cask "sitara" do
  version "8.1.0"
  sha256 "6b49bac57c7ac0b92c95b3832a423f6ee4f20473091b88b4c71a167adbd9aa34"

  url "https://github.com/muhib-karim/sitara/releases/download/v#{version}/Sitara-#{version}.dmg",
      verified: "github.com/muhib-karim/sitara/"
  name "Sitara"
  desc "Open-source music studio with bundled audio, AutoEQ and karaoke"
  homepage "https://muhib-karim.github.io/sitara/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Sitara.app"

  caveats <<~EOS
    Sitara is an unsigned build distributed outside the Mac App Store. On first launch,
    allow it under System Settings -> Privacy & Security -> Open Anyway, or run:
      xattr -dr com.apple.quarantine /Applications/Sitara.app
  EOS

  zap trash: [
    "~/Library/Application Support/Sitara",
    "~/Library/Caches/app.sitara.music.desktop",
    "~/Library/Preferences/app.sitara.music.desktop.plist",
    "~/Library/Saved Application State/app.sitara.music.desktop.savedState",
  ]
end
