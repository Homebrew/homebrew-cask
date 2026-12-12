cask "quiet-md" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.11"
  sha256 arm:   "0bd52b9d93b03d453e9c7f1fd95788224cc76cdb64440e28f2dc80669c40877a",
         intel: "a2feaa201ae9df2fe110cd978495fa839473fe1d43bcf38e3c4863e37e2742cf"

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
