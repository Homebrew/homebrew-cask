cask "nucleo" do
  arch arm: "-silicon"

  version "4.3.0"
  sha256 arm:   "f3e86c3f6eab869ada609e76d392e360e89916605f06c1f231036d0c1bc2c1f9",
         intel: "b914d80df86a7bb26f8e1ba3d891e09c595469354a6006b783e8aef0402699ba"

  url "https://downloads.nucleoapp.com/mac#{arch}/Nucleo_#{version}.zip"
  name "Nucleo"
  desc "Icon manager and library"
  homepage "https://nucleoapp.com/"

  livecheck do
    url "https://nucleoapp.com/updates"
    regex(/href=.*?Nucleo[._-]v?(\d+(?:\.\d+)+)\.zip/i)
  end

  depends_on :macos

  app "Nucleo.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/co.ambercreative.nucleo.sfl*",
    "~/Library/Application Support/Nucleo",
    "~/Library/Logs/Nucleo",
    "~/Library/Preferences/co.ambercreative.nucleo.plist",
    "~/Library/Saved Application State/co.ambercreative.nucleo.savedState",
  ]
end
