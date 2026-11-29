cask "velaterm" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.8"
  sha256 arm:   "8d6a405e1217d6cf65a279ad8c8b17a8808bd4279671c8b3073f07a4c2ef7b76",
         intel: "6209a846d29aa788231c827c3d753d81448832d61f3c9e494cef78962c6b3686"

  url "https://dl.velaterm.com/#{version}/VelaTerm_#{version}_#{arch}.dmg"
  name "VelaTerm"
  desc "Terminal multiplexer and agentic development environment for AI coding agents"
  homepage "https://velaterm.com/"

  livecheck do
    url "https://velaterm.com/api/downloads"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "VelaTerm.app"

  uninstall quit: "io.vlinx.vlxterm.release"

  zap trash: [
    "~/Library/Application Support/io.vlinx.vlxterm.release",
    "~/Library/Caches/io.vlinx.vlxterm.release",
    "~/Library/Preferences/io.vlinx.vlxterm.release.plist",
    "~/Library/Saved Application State/io.vlinx.vlxterm.release.savedState",
    "~/Library/WebKit/io.vlinx.vlxterm.release",
  ]
end
