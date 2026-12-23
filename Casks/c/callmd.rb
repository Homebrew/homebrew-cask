cask "callmd" do
  arch arm: "arm64", intel: "x64"

  version "2.1.2"
  sha256 arm:   "d943d24d730b318a195cca17db908777ed4ddf297975557a6ca92a0280eef339",
         intel: "7ba55e75c128277744e91bc3a35e61d3c888a06fb32a66e329a3590ca1efe5cc"

  url "https://artifacts.videodb.io/call.md/v#{version}/call.md-#{version}-mac-#{arch}.dmg"
  name "Call.md"
  desc "Talk to your meeting while it's still happening"
  homepage "https://videodb.io/apps/call-md?utm_source=github.com/Homebrew/homebrew-cask&utm_medium=directory"

  livecheck do
    url "https://github.com/video-db/call.md/releases/latest"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Call.md.app"

  zap trash: [
    "~/Library/Application Support/Call.md",
    "~/Library/Preferences/com.videodb.call-md.plist",
    "~/Library/Saved Application State/com.videodb.call-md.savedState",
  ]
end
