cask "sakura" do
  arch arm: "arm64", intel: "x86_64"

  version "3.2.0.1"
  sha256 arm:   "3c263a3a8e219520a641ca98d553be029f4c02b5a5419673c674267f4de2dae3",
         intel: "67dffa87a359b3905a9e27ae6a9fceeadd2854c847da6d8627b1db013f8c49a4"

  url "https://nya.globalslb.net/natfrp/client/launcher-macos/#{version}/SakuraLauncher_macOS_#{arch}.dmg"
  name "SakuraLauncher"
  desc "Launcher of SakuraFrp"
  homepage "https://www.natfrp.com/tunnel/download"

  livecheck do
    url "https://nya.globalslb.net/natfrp/client/launcher-macos/"
    regex(%r{href=["']?v?(\d+(?:\.\d+)+)/?["' >]}i)
  end

  auto_updates true
  depends_on macos: :ventura

  app "SakuraLauncher.app"

  uninstall quit: "com.natfrp.launcher"

  zap trash: [
    "~/Library/Application Scripts/com.natfrp.launcher.ui",
    "~/Library/Containers/com.natfrp.launcher.ui",
  ]
end
