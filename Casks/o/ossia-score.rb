cask "ossia-score" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "3.9.1"
  sha256 arm:   "ca2b88df85980897cd12fc431c1d5977fa66d19c27d61433c56b3f7e1e4a5ee1",
         intel: "7eeb129a679a2de1ed854d5f2fe0f41863665c19824c9ff7ad55a34a4cf56292"

  url "https://github.com/ossia/score/releases/download/v#{version}/ossia.score-#{version}-macOS-#{arch}.dmg"
  name "ossia score"
  desc "Interactive sequencer for intermedia art"
  homepage "https://ossia.io/"

  livecheck do
    url :url
    regex(/ossia[._-]score[._-]v?(\d+(?:[.-]\d+)+)[._-]macOS[._-]#{arch}\.dmg/i)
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

  depends_on macos: :monterey

  app "ossia score.app"

  uninstall quit: "io.ossia.score"

  zap trash: [
    "~/Library/Preferences/io.ossia.score.plist",
    "~/Library/Saved Application State/io.ossia.score.savedState",
  ]
end
