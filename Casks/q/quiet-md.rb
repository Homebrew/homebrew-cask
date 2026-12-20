cask "quiet-md" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.15"
  sha256 arm:   "516615725518d0bbc3c86f72148e380fdd9e586a271cc2ba1de03608a0f5b5b3",
         intel: "3f396c6ec272ed2aa30abc28849cd3dbd9bf7282f6bc51945811daaabc3561e3"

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
