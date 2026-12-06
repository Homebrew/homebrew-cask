cask "gcs" do
  arch arm: "arm64", intel: "amd64"

  version "5.63.0"
  sha256 arm:   "b3216928efd0e44c0c8fe86615e4fd885d890d2952cf883026e52cb8d719bcd2",
         intel: "aec886b4a31a8adfd41e369341d06da65b0a0efa821ec7cd3312359ad0cfae7b"

  url "https://github.com/richardwilkes/gcs/releases/download/v#{version}/gcs-#{version}-macos-#{arch}.dmg"
  name "gcs"
  desc "Character sheet editor for the GURPS Fourth Edition roleplaying game"
  homepage "https://gurpscharactersheet.com/"

  depends_on :macos

  app "GCS.app"

  zap trash: [
    "~/GCS",
    "~/Library/Application Support/com.trollworks.gcs",
    "~/Library/Logs/com.trollworks.gcs",
    "~/Library/Logs/gcs.log",
    "~/Library/Preferences/com.trollworks.gcs.plist",
    "~/Library/Preferences/gcs.json",
    "~/Library/Saved Application State/com.trollworks.gcs.savedState",
  ]
end
