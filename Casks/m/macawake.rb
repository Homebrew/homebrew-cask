cask "macawake" do
  version "0.2.16"
  sha256 "ca170f962b943b808f69c7f5cd49282f452367178b312ecd5c63ff74ea1a62e4"

  url "https://downloads.macawake.cc/releases/ca170f962b943b808f69c7f5cd49282f452367178b312ecd5c63ff74ea1a62e4/MacAwake-0.2.16-77.dmg",
      verified: "Developer ID Application: China Digital Corporation Limited (S62KNSC72L)"
  name "MacAwake"
  desc "Menu bar utility that keeps the Mac awake so coding agents keep running"
  homepage "https://macawake.cc/"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "MacAwake.app"

  auto_updates true
end
