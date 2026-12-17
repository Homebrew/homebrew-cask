cask "quiet-md" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.13"
  sha256 arm:   "c27a67151696a862491ccf4e2042bd231d166b5dce9c0384eb5ffc8929501670",
         intel: "263cce1f2ae3b2f0f36bb1de4925e39fe14ca3e33f308893826e1c208560bce4"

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
