cask "utools" do
  arch arm: "-arm64"

  version "8.1.2"
  sha256 arm:   "30fbbf4dbc757f5beb0d6ec8e2f3157c7c98fe182f09cac7b29737d2c4fa375f",
         intel: "2724334323986cd3033fd51ddbb54fb0976be52dde4671ea1524b8a39943d24b"

  url "https://open.u-tools.cn/download/uTools-#{version}#{arch}.dmg"
  name "uTools"
  desc "Plug-in productivity tool set"
  homepage "https://www.u-tools.cn/"

  livecheck do
    url "https://www.u-tools.cn/download/"
    regex(/uTools[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on :macos

  app "uTools.app"

  uninstall quit: "org.yuanli.utools"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.yuanli.utools.sfl*",
    "~/Library/Application Support/uTools",
    "~/Library/Logs/uTools",
    "~/Library/Preferences/org.yuanli.utools.plist",
  ]
end
