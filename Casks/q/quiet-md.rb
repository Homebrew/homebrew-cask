cask "quiet-md" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.16"
  sha256 arm:   "55460c0b5eac46188bce7d7fdc196588126c367949743e6de2fa58e62e75c749",
         intel: "2116c9bfd124e37348fdd632d78594369bd42fb4f8d6071bc72a8a5e80fa10b8"

  url "https://github.com/s1dashu/quiet-md/releases/download/v#{version}/quiet-md-#{version}-macos-#{arch}.dmg"
  name "Quiet"
  desc "Markdown editor"
  homepage "https://quiet.md/"

  auto_updates true
  conflicts_with cask: "quiet"
  depends_on macos: :ventura

  app "Quiet.app"
  binary "#{appdir}/Quiet.app/Contents/MacOS/quiet"

  zap trash: [
    "~/Library/Application Support/quiet-md",
    "~/Library/Application Support/quiet.md",
    "~/Library/Caches/com.s1dashu.quietmd",
    "~/Library/Caches/quiet-md",
    "~/Library/Logs/quiet.md",
    "~/Library/Preferences/com.s1dashu.quietmd.plist",
  ]
end
