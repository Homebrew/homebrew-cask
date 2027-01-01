cask "quiet-md" do
  arch arm: "arm64", intel: "x86_64"

  sha256 arm:   "7297dd69ab9df954b6e2ad36822cdce66c8d9b10c442b16f526ce817c565470d",
         intel: "76799b4d3302e494d6cf7b105d8c1fd0be049279577b8010557dbf471fb617b0"

  on_arm do
    version "0.2.20"
  end
  on_intel do
    version "0.2.17"
  end

  url "https://github.com/s1dashu/quiet-md/releases/download/v#{version}/quiet-md-#{version}-macos-#{arch}.dmg"
  name "Quiet"
  desc "Markdown editor"
  homepage "https://quiet.md/"

  livecheck do
    url :url
    regex(%r{/quiet-md[._-](\d+(?:\.\d+)+)[._-]macos[._-]#{arch}\.dmg}i)
    strategy :github_latest do |json, regex|
      match = json["body"]&.match(regex)
      next if match.blank?

      match[1]
    end
  end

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
