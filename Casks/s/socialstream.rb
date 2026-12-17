cask "socialstream" do
  arch arm: "arm64", intel: "x64"

  version "0.4.73"
  sha256 arm:   "a7985244e85af3c12159f40c26ec2dce07c942f8e9b3301f70205e7cf108bd45",
         intel: "dab69d1825fc35a4a598299a6121e3b0e1b049d3cfddc585aff74e0b1b049a81"

  url "https://github.com/steveseguin/social_stream/releases/download/v#{version}/socialstreamninja_mac_v#{version}_#{arch}.dmg"
  name "Social Stream"
  name "Social Stream Ninja"
  desc "Consolidate, control, and customise live social messaging streams"
  homepage "https://socialstream.ninja/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "socialstream.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/socialstream.electron.sfl*",
    "~/Library/Application Support/socialstream",
    "~/Library/Preferences/socialstream.electron.plist",
    "~/Library/Saved Application State/socialstream.electron.savedState",
  ]
end
