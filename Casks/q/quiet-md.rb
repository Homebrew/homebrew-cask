cask "quiet-md" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.8"
  sha256 arm:   "626300d67ea23963650805c1cff2b0b1eaa2f6e69c908e4594ef9110dc8d3bb6",
         intel: "f82b8c6c0735b2509dd87c343a05cab4ffc3075c859e07c9a6ccf663c67678c7"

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
