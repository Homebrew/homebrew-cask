cask "atv-remote" do
  arch arm: "-arm64"

  version "2.3.1"
  sha256 arm:   "a34a645f8d40b0fea0940999015a542efca4962ac3e29ec6b3d3c99b14929aec",
         intel: "76fd0dff3a8f815747ccea4f571047dcb67c6e15ba2cedb3c6690794651ea87b"

  url "https://github.com/bsharper/atv-desktop-remote/releases/download/v#{version}/ATV.Remote-#{version}#{arch}.dmg"
  name "ATV Remote"
  desc "Control Apple TV from your desktop"
  homepage "https://github.com/bsharper/atv-desktop-remote"

  # Upstream marks some releases that use a stable version format (v1.2.3) as
  # pre-release on GitHub.
  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "ATV Remote.app"

  uninstall quit: "com.electron.atvMacRemote"

  zap trash: [
    "~/Library/Application Support/ATV Remote",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.electron.atvmacremote.sfl*",
    "~/Library/Preferences/com.electron.atvDesktopRemote.plist",
    "~/Library/Preferences/com.electron.atvMacRemote.plist",
    "~/Library/Saved Application State/com.electron.atvDesktopRemote.savedState",
  ]
end
