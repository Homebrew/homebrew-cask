cask "velaterm" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.10"
  sha256 arm:   "00b1c1728116d6e25e7b3061d3645f709933e4833445b9e928a7317cf89236e3",
         intel: "22c59f0daa7abb130f08094d563540b306dd601396663384592d71c7b95b42eb"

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
