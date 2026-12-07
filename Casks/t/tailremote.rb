cask "tailremote" do
  version "1.0.2"
  sha256 "31925dbe71ce9c02e15c47ba22f00ac9e5f4f5e1641121ab78f9617c68c0ebfb"

  url "https://github.com/LewisOrton/tailremote/releases/download/v#{version}/TailRemote-#{version}-arm64.dmg"
  name "TailRemote"
  desc "Peer-to-peer WebRTC remote desktop host over Tailscale and LAN"
  homepage "https://tailremote.com/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "TailRemote.app"
  binary "#{appdir}/TailRemote.app/Contents/MacOS/TailRemote", target: "tailremote"

  uninstall launchctl: "com.reddawn.tailremote.daemon",
            quit:      "com.reddawn.tailremote"

  zap trash: [
    "~/Library/Application Support/TailRemote",
    "~/Library/HTTPStorages/com.reddawn.tailremote",
    "~/Library/Preferences/com.reddawn.tailremote.plist",
  ]
end
