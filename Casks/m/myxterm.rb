cask "myxterm" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.1"
  sha256 arm:   "3ee709185e59e5556fedeeff1ef6a635ffb67d963cfd45fe42c6715a0ca0f043",
         intel: "efb10cb0215479f2287da45563668570b49d88ea87b6ddb085306db732bd40c0"

  url "https://github.com/adramelech/MyXterm/releases/download/v#{version}/myxterm-macos-#{arch}-v#{version}.dmg"
  name "MyXterm"
  desc "Terminal and remote desktop client"
  homepage "https://myxterm.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "MyXterm.app"

  zap trash: [
    "~/Library/Application Support/MyXterm",
    "~/Library/Caches/MyXterm",
    "~/Library/Preferences/org.myxterm.MyXterm.plist",
    "~/Library/Saved Application State/org.myxterm.MyXterm.savedState",
  ]
end
