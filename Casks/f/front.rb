cask "front" do
  arch arm: "arm64", intel: "x64"

  version "3.82.4"
  sha256 arm:   "3426108da6448cca48cadccd6118bc673cafcf77650413af220556d43cdbf302",
         intel: "00423238f789ba20bf07dc4d9064c24fd6349ecf2a6d0a3a815c873db52331b0"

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
