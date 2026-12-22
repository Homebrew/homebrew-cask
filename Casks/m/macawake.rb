cask "macawake" do
  version "0.2.16"
  sha256 :no_check

  url "https://downloads.macawake.cc/releases/ca170f962b943b808f69c7f5cd49282f452367178b312ecd5c63ff74ea1a62e4/MacAwake-0.2.16-77.dmg"
  name "MacAwake"
  desc "Menu bar utility that keeps the computer awake so coding agents keep running"
  homepage "https://macawake.cc/"

  livecheck do
    url "https://macawake.pages.dev/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MacAwake.app"

  zap login_item: "com.macawake.app",
      trash:      [
        "~/Library/Application Support/com.macawake.app",
        "~/Library/Application Support/MacAwake",
        "~/Library/Preferences/com.macawake.app.plist",
        "~/Library/Saved Application State/com.macawake.app.savedState",
      ]
end
