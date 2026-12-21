cask "beatunes" do
  arch arm: "arm64", intel: "x86_64"

  version "6.0.4"
  sha256 arm:   "f8fe5128306e11fb5f8e6720f8d9fb016b5cec99086bb08da2fe256f7d984221",
         intel: "f8efb69e316ca844bc59a4b7d5c469728947de4e676f9e07a7c54d853770654b"

  url "https://coxy.beatunes.com/download/beaTunes-#{version.dots_to_hyphens}-#{arch}.dmg"
  name "beaTunes"
  desc "Analyze, inspect, and play songs"
  homepage "https://www.beatunes.com/"

  livecheck do
    url "https://www.beatunes.com/en/download-dmg-#{arch}.html"
    regex(/href=.*?beaTunes[._-]?v?(\d+(?:-\d+)+)[._-]#{arch}\.dmg/i)
    strategy :page_match do |page, regex|
      page.scan(regex)&.map { |match| match[0].tr("-", ".") }
    end
  end

  depends_on :macos

  app "beaTunes.app"

  zap trash: [
    "~/Library/Application Support/beaTunes",
    "~/Library/Caches/beaTunes",
    "~/Library/Logs/beaTunes",
    "~/Library/Preferences/com.tagtraum.beatunes.plist",
  ]
end
