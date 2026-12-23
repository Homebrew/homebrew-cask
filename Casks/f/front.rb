cask "front" do
  arch arm: "arm64", intel: "x64"

  version "3.84.1"
  sha256 arm:   "066f3bc7f3116154a7be088712fbf21ac88f6a1823469c6734874fe4f06510c2",
         intel: "0f08748960f5fbdb70c941e158634e638a8f722ac13743d68391e34858d3a860"

  url "https://dl.frontapp.com/desktop/builds/#{version}/Front-#{version}-#{arch}.zip"
  name "Front"
  desc "Customer communication platform"
  homepage "https://front.com/"

  livecheck do
    url "https://dl.frontapp.com/desktop/updates/latest/mac/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "Front.app"

  zap trash: [
    "~/Library/Application Scripts/com.frontapp.Front.ShareExtension",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.frontapp.front.sfl*",
    "~/Library/Application Support/Front",
    "~/Library/Caches/Front",
    "~/Library/Containers/com.frontapp.Front.ShareExtension",
    "~/Library/FrontBoard",
    "~/Library/Logs/Front",
    "~/Library/Preferences/com.frontapp.Front.plist",
    "~/Library/Saved Application State/com.frontapp.Front.savedState",
  ]
end
