cask "capy" do
  arch arm: "arm64", intel: "x64"

  version "0.13.4"
  sha256 arm:   "1426cf77935a93bb12c0cf1864a51bce112197150afe5a27390a6dd1cd96db6b",
         intel: "9a7114be9298ce9eee76ad73f2c3d12b29044f7c0e806f1672f33b7f20e81548"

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
