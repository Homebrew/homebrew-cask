cask "frescobaldi" do
  arch intel: "-Intel"

  version "4.0.8"
  sha256 arm:   "d80de112e10c4e018732010d6cd818e338255c4b42d829bc56f7c48dca35f1cf",
         intel: "222cee2a0a43096cc2097e95a24a10d328bbd6fa4840c294e9f2cc6ca5cd37d7"

  url "https://github.com/frescobaldi/frescobaldi/releases/download/v#{version}/Frescobaldi-#{version}#{arch}.dmg"
  name "Frescobaldi"
  desc "LilyPond editor"
  homepage "https://frescobaldi.org/"

  # Not every GitHub release provides a file for macOS, so we check multiple
  # recent releases instead of only the "latest" release.
  livecheck do
    url :url
    regex(/^Frescobaldi[._-]v?(\d+(?:\.\d+)+)#{arch}\.dmg$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        release["assets"]&.map do |asset|
          match = asset["name"]&.match(regex)
          next if match.blank?

          match[1]
        end
      end.flatten
    end
  end

  depends_on :macos

  app "Frescobaldi.app"

  zap trash: [
    "~/Library/Application Support/frescobaldi",
    "~/Library/Preferences/org.frescobaldi.frescobaldi.plist",
  ]
end
