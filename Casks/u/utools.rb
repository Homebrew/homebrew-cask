cask "utools" do
  arch arm: "-arm64"

  version "8.1.1"
  sha256 arm:   "ca24c74b39435614a2cef198ca113c0ce70b000a77cbe47822f2bfc446cd2289",
         intel: "8aabe4aff40912b1e7d7816a3c6817932e48e25455fabdcda0c40ea1ea505a0c"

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
