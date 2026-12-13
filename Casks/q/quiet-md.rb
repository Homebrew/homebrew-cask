cask "quiet-md" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.12"
  sha256 arm:   "a972bcfd935533801e1de8c64e5365f02e28b8540020c679af6bac163dc02078",
         intel: "0fca1a507f50086afd7d3a1f6bf1b118ec158fce4fa55fbf3e861e603afba87e"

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
