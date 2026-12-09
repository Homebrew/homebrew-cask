cask "quiet-md" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.5"
  sha256 arm:   "62ac9b265f228869b1e1bd1ee3f6ee365b0e06239808412e520eebe4d1a4131a",
         intel: "2b4603e61b978dcfe41ad720d6719d3730f5157715ae31d8705b8ef33b14a2e4"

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
