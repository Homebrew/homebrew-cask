cask "heycue" do
  arch arm: "arm64", intel: "x64"

  version "1.4.0,57"
  sha256 arm:   "656a92bd48d6a6c6c4f6e024a073e7d974b550f37e0469f140a58570b890c1b1",
         intel: "068c420eee3b8c97bf8c8d27566e557115f3334d012c90623ac8b01484621540"

  url "https://download.heycue.io/cue/production/stable/mac/releases/#{version.csv.first}-build-#{version.csv.second}-#{arch}.dmg"
  name "Cue by Sophon"
  desc "Desktop voice dictation, meeting notes, and AI agent"
  homepage "https://heycue.io/"

  livecheck do
    url "https://dl.heycue.io/stable/latest.json"
    strategy :json do |json|
      version = json["productVersion"]
      build = json["buildNumber"]
      next if version.blank? || build.blank?

      "#{version},#{build}"
    end
  end

  auto_updates true
  conflicts_with cask: "manus-cue"
  depends_on macos: :ventura

  app "Cue.app"

  uninstall quit: "dev.tinyclaw.desktop"

  zap trash: [
    "~/Library/Application Support/dev.tinyclaw.desktop",
    "~/Library/Caches/dev.tinyclaw.desktop",
    "~/Library/Preferences/dev.tinyclaw.desktop.plist",
    "~/Library/Saved Application State/dev.tinyclaw.desktop.savedState",
  ]
end
