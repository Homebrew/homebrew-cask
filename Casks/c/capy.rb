cask "capy" do
  arch arm: "arm64", intel: "x64"

  version "0.13.1"
  sha256 arm:   "ac88a18ccd140a36b8e2a7569f9110c4d1c8b48c00a8d30160130cf2b7fed18f",
         intel: "0b3fac1d1e6aca4e6a45915e627ed36032c1738522e32d17114841d9b7e97951"

  url "https://downloads.capy.ai/stable/Capy-#{version}-#{arch}.dmg"
  name "Capy"
  desc "Desktop app for coding agents"
  homepage "https://capy.ai/"

  livecheck do
    url "https://downloads.capy.ai/stable/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Capy.app"

  uninstall quit: "ai.capy.desktop"

  zap trash: [
    "~/Library/Application Support/Capy",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ai.capy.desktop.sfl*",
    "~/Library/Preferences/ai.capy.desktop.plist",
  ]
end
